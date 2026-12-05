import Lean
import Lean.Server.InfoUtils

open Lean Elab

def goals (ctx : ContextInfo) (mctx : MetavarContext) (ids : List MVarId) : IO (List String) :=
  { ctx with mctx := mctx }.runMetaM {} <| ids.mapM fun id => do
    pure (← Meta.ppGoal id).pretty

def capture (input : Parser.InputContext) (tree : InfoTree) (out : IO.Ref (Array Json)) : IO Unit :=
  tree.visitM' (postNode := fun ctx entry _ => do
    let .ofTacticInfo ti := entry | pure ()
    let some start := ti.stx.getPos? true | pure ()
    let some ending := ti.stx.getTailPos? true | pure ()
    let command := toString ti.stx.getKind
    if #["Lean.Parser.Term.byTactic", "Lean.Parser.Tactic.tacticSeq",
         "Lean.Parser.Tactic.tacticSeq1Indented", "Lean.Parser.Tactic.tacticSeqBracketed"].contains command then
      return ()
    if ti.goalsBefore.isEmpty then return ()
    let before ← goals ctx ti.mctxBefore ti.goalsBefore
    let after ← goals ctx ti.mctxAfter ti.goalsAfter
    let pos := input.fileMap.toPosition start
    let endPos := input.fileMap.toPosition ending
    out.modify (·.push (Json.mkObj [
      ("line", toJson pos.line), ("column", toJson pos.column), ("end_line", toJson endPos.line),
      ("kind", toJson command), ("syntax", toJson (ti.stx.reprint.getD command)),
      ("before", toJson before), ("after", toJson after)])))

def main (args : List String) : IO UInt32 := do
  let [source, dest] := args | throw <| IO.userError "Usage: Trace.lean SOURCE OUTPUT"
  initSearchPath (← findSysroot)
  let input := Parser.mkInputContext (← IO.FS.readFile source) source
  let (header, parser, messages) ← Parser.parseHeader input
  let (env, messages) ← processHeader header {} messages input
  let state ← IO.processCommandsIncrementally input parser (Command.mkState env messages {}) none
  if state.commandState.messages.hasErrors then
    for error in state.commandState.messages.toList do IO.eprintln (← error.toString)
    return 1
  let buffer ← IO.mkRef #[]
  for tree in state.commandState.infoState.trees.toArray do
    capture input tree buffer
  IO.FS.writeFile dest (Json.arr (← buffer.get)).compress
  return 0
