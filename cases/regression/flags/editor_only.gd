@tool
extends TR_Case

## The body runs only in the editor.

const RunHost = CaseSession.RunHost

static func _features() -> int:
	return Flags.EDITOR_ONLY


func _title() -> String:
	return ""


func _description() -> String:
	return "The body runs only in the editor."


func _run_test() -> int:
	session.check( session.host == RunHost.EDITOR, "host" )
	session.check( session.hint, "hint" )
	return session.runcode
