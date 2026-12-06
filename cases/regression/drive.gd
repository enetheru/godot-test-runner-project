extends RefCounted

## Runs a planted body on its own session and returns that session's status.
## The caller stays a passing case.

const CaseSession = preload("uid://blrcpfnrs606p")
const StrategySession = preload("uid://yfn2jm4gvf36")


static func run( outer:CaseSession, body:TR_Case ) -> int:
	var inner := CaseSession.new()
	inner.host = outer.host
	inner.case_path = outer.case_path
	inner.load_listed_hooks = false
	if outer.scene_tree != null:
		inner.attach_tree( outer.scene_tree )
	else:
		inner.attach_loop()

	var turn := StrategySession.Turn.new()
	turn.host = outer.host
	turn.tree = outer.scene_tree
	turn.add_body( inner, body )
	turn.arm()
	await turn.idle
	return inner.status
