@tool
extends TR_Case

## The body runs only where a scene tree exists.

static func _features() -> int:
	return Flags.NEEDS_TREE


func _title() -> String:
	return ""


func _description() -> String:
	return "The body runs only where a scene tree exists."


func _run_test() -> int:
	session.check( session.scene_tree != null, "tree" )
	return session.runcode
