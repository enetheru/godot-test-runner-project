@tool
extends TR_Case

## The body runs only when the project main scene was started.

static func features() -> int:
	return Flags.NEEDS_MAIN_SCENE


func _title() -> String:
	return ""


func _description() -> String:
	return "The body runs only when the project main scene was started."


func _run_test() -> int:
	session.check( session.main_scene_started, "main scene" )
	return session.runcode
