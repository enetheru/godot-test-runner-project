@tool
extends TR_Case

## The body runs only when the host has a window.

static func _features() -> int:
	return Flags.NEEDS_WINDOW


func _title() -> String:
	return ""


func _description() -> String:
	return "The body runs only when the host has a window."


func _run_test() -> int:
	session.check( DisplayServer.get_name() != "headless", "window" )
	return session.runcode
