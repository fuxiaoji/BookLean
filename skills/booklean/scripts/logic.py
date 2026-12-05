"""A typed finite-model language with independent Z3 and Lean renderers."""

import ast
import keyword
import re

import z3

NAME = re.compile(r"[A-Za-z][A-Za-z0-9_]*\Z")
OPS = {ast.Add: "+", ast.Sub: "-", ast.Mult: "*", ast.Eq: "=", ast.NotEq: "≠",
       ast.Lt: "<", ast.LtE: "≤", ast.Gt: ">", ast.GtE: "≥"}


def check_variables(variables):
    for name, bounds in variables.items():
        if not NAME.fullmatch(name) or keyword.iskeyword(name) or name in {"implies", "iff"}:
            raise ValueError(f"Invalid variable name: {name}")
        if bounds == "bool":
            continue
        if not isinstance(bounds, list) or len(bounds) != 2 or any(type(v) is not int for v in bounds):
            raise ValueError(f"{name} must be bool or a pair of integer bounds")
        if bounds[0] > bounds[1]:
            raise ValueError(f"Empty domain: {name}")


def parse(expression, variables):
    if not isinstance(expression, str) or len(expression) > 4000:
        raise ValueError("Expression must be a string of at most 4,000 characters")
    root = ast.parse(expression, mode="eval").body

    def walk(node):
        if isinstance(node, ast.Name) and node.id in variables:
            return ("prop" if variables[node.id] == "bool" else "int", "var", node.id)
        if isinstance(node, ast.Constant) and type(node.value) in {bool, int}:
            return ("prop" if type(node.value) is bool else "int", "value", node.value)
        if isinstance(node, ast.UnaryOp):
            item = walk(node.operand)
            if isinstance(node.op, ast.Not) and item[0] == "prop":
                return ("prop", "not", item)
            if isinstance(node.op, ast.USub) and item[0] == "int":
                return ("int", "-", ("int", "value", 0), item)
        if isinstance(node, ast.BinOp) and type(node.op) in {ast.Add, ast.Sub, ast.Mult}:
            args = walk(node.left), walk(node.right)
            if all(x[0] == "int" for x in args):
                return ("int", OPS[type(node.op)], *args)
        if isinstance(node, ast.Compare) and all(type(op) in OPS for op in node.ops):
            args = [walk(x) for x in (node.left, *node.comparators)]
            clauses = []
            for op, a, b in zip(node.ops, args, args[1:]):
                symbol = OPS[type(op)]
                if a[0] != b[0] or (a[0] == "prop" and symbol not in {"=", "≠"}):
                    raise ValueError("Comparison operands have incompatible types")
                clauses.append(("prop", symbol, a, b))
            return clauses[0] if len(clauses) == 1 else ("prop", "and", *clauses)
        if isinstance(node, ast.BoolOp):
            args = [walk(x) for x in node.values]
            if all(x[0] == "prop" for x in args):
                return ("prop", "and" if isinstance(node.op, ast.And) else "or", *args)
        if (isinstance(node, ast.Call) and isinstance(node.func, ast.Name)
                and node.func.id in {"implies", "iff"} and len(node.args) == 2 and not node.keywords):
            args = [walk(x) for x in node.args]
            if all(x[0] == "prop" for x in args):
                return ("prop", node.func.id, *args)
        raise ValueError(f"Unsupported or mistyped expression: {ast.unparse(node)}")

    formula = walk(root)
    if formula[0] != "prop":
        raise ValueError("A model group must express a proposition")
    return formula


def names(expr):
    _, op, *args = expr
    if op == "var":
        return {args[0]}
    if op == "value":
        return set()
    return set().union(*(names(arg) for arg in args))


def negation(expr):
    return ("prop", "not", expr)


def conjunction(parts):
    return ("prop", "and", *parts) if parts else ("prop", "value", True)


def relation(kind, antecedents, target):
    condition = conjunction(antecedents)
    if kind == "entailment":
        return conjunction([condition, negation(target)])
    if kind == "equivalence":
        return negation(("prop", "iff", *antecedents))
    return condition


def activation_conditions(premises, target):
    """Require a live branch for each asserted conditional in a conclusion."""
    paths = []

    def visit(expr, guards):
        _, op, *args = expr
        if op == "implies":
            visit(args[1], (*guards, args[0]))
        elif op == "and":
            for child in args:
                visit(child, guards)
        elif guards and guards not in paths:
            paths.append(guards)

    visit(target, ())
    return [conjunction([*premises, *path]) for path in paths] or [conjunction(premises)]


def smt(expr, symbols):
    typ, op, *args = expr
    if op == "var":
        return symbols[args[0]]
    if op == "value":
        return z3.BoolVal(args[0]) if typ == "prop" else z3.IntVal(args[0])
    parts = [smt(arg, symbols) for arg in args]
    connectives = {"and": z3.And, "or": z3.Or, "not": z3.Not, "implies": z3.Implies}
    if op in connectives:
        return connectives[op](*parts)
    x, y = parts
    return {"=": lambda: x == y, "≠": lambda: x != y, "iff": lambda: x == y,
            "<": lambda: x < y, "≤": lambda: x <= y, ">": lambda: x > y,
            "≥": lambda: x >= y, "+": lambda: x + y, "-": lambda: x - y,
            "*": lambda: x * y}[op]()


def lean(expr, variables, values=None):
    typ, op, *args = expr
    if op == "value" or (op == "var" and values is not None):
        value = args[0] if op == "value" else values[args[0]]
        if typ == "prop":
            return "True" if value else "False"
        return f"({value} : Int)"
    if op == "var":
        name = args[0]
        if typ == "prop":
            return f"(v_{name} = true)"
        return f"((v_{name}.val : Int) + ({variables[name][0]} : Int))"
    parts = [lean(arg, variables, values) for arg in args]
    if op == "not":
        return f"(¬ {parts[0]})"
    if op in {"and", "or"}:
        sep = " ∧ " if op == "and" else " ∨ "
        return "(" + sep.join(parts) + ")"
    if op in {"=", "≠"} and args[0][0] == "prop":
        equiv = f"({parts[0]} ↔ {parts[1]})"
        return equiv if op == "=" else f"(¬ {equiv})"
    connective = {"implies": "→", "iff": "↔"}.get(op, op)
    return f"({parts[0]} {connective} {parts[1]})"
