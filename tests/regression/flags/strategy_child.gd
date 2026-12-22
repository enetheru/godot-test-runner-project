@tool
extends TR_Case

## This script is left out of the tree. A strategy may still name its path.

static func _features() -> int:
	return Flags.STRATEGY_CHILD


func _title() -> String:
	return ""


func _description() -> String:
	return "This script is left out of the tree. A strategy may still name its path."


func _run_test() -> int:
	return OK
