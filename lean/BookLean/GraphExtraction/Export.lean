import Lean

open Lean Elab Command Meta

namespace BookLean.Atlas

def names (xs : Array Name) : Json :=
  toJson ((xs.map toString).qsort (· < ·))

def direct (c : ConstantInfo) (proof : Bool) : Array Name :=
  if proof then (c.value? true).map Expr.getUsedConstants |>.getD #[] else c.type.getUsedConstants

partial def closure (env : Environment) (proof : Bool) (pending : List Name)
    (seen : NameSet := {}) : NameSet :=
  match pending with
  | [] => seen
  | x :: tail =>
    if seen.contains x then closure env proof tail seen
    else
      let next := (env.find? x).map (direct · proof) |>.getD #[]
      closure env proof (next.toList ++ tail) (seen.insert x)

def describe (c : ConstantInfo) (roots : Bool) : MetaM Json := do
  let env ← getEnv
  let statement ← ppExpr c.type
  let axioms ← collectAxioms c.name
  let value ← match c.value? true with
    | some term => do
        let pretty ← ppExpr term
        pure (some (pretty.pretty.take 12000).toString)
    | none => pure none
  let binders ← forallTelescope c.type fun xs _ =>
    xs.mapM fun x => do
      let decl ← x.fvarId!.getDecl
      let ty ← ppExpr decl.type
      pure (Json.mkObj [("name", toJson (toString decl.userName)), ("type", toJson ty.pretty)])
  pure <| Json.mkObj [
    ("name", toJson (toString c.name)), ("type", toJson statement.pretty),
    ("value", toJson value), ("binders", toJson binders),
    ("has_value", toJson (c.value? true).isSome),
    ("statement_direct", names (direct c false)), ("proof_direct", names (direct c true)),
    ("statement_transitive", if roots then names (closure env false (direct c false).toList).toArray else Json.null),
    ("proof_transitive", if roots then names (closure env true (direct c true).toList).toArray else Json.null),
    ("axioms", names axioms)]

set_option maxHeartbeats 0 in
elab "#atlas_export " stem:str " to " path:str : command => do
  let env ← getEnv
  let roots := env.constants.toList.filterMap fun (name, _) =>
    if (toString name).startsWith stem.getString then some name else none
  let roots := roots.toArray.qsort (fun l r => toString l < toString r)
  if roots.isEmpty then throwError "No Atlas declarations for {stem.getString}"
  let rows ← liftTermElabM do
    roots.mapM fun name => do describe (← getConstInfo name) true
  liftIO <| IO.FS.writeFile path.getString (Json.arr rows).compress

end BookLean.Atlas
