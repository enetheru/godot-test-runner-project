@tool
extends TR_Case

## This case needs a window, so it does not share a launch with a headless case.

func _title() -> String:
	return ""


func _description() -> String:
	return "This case needs a window, so it does not share a launch with a headless case."


func _run_test() -> int:
	session.check( DisplayServer.get_name() != "headless", "window" )
	return session.runcode


static func _features() -> int:
	return Flags.NEEDS_WINDOW
