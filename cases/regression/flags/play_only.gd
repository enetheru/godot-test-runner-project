@tool
extends TR_Case

## The body runs only on a play host.

static func _features() -> int:
	return Flags.PLAY_ONLY


func _title() -> String:
	return ""


func _description() -> String:
	return "The body runs only on a play host."


func _run_test() -> int:
	session.check( session.host == session.Host.PLAY, "host" )
	return session.runcode
