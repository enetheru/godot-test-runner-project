@tool
extends TR_Case

## The budget is shorter than the wait.
## The host reports timeout. The script host refuses this before the body.

const NEEDS_TREE: bool = true


#      ██████  ██    ██ ███████ ██████  ██████  ██ ██████  ███████ ███████     #
#     ██    ██ ██    ██ ██      ██   ██ ██   ██ ██ ██   ██ ██      ██          #
#     ██    ██ ██    ██ █████   ██████  ██████  ██ ██   ██ █████   ███████     #
#     ██    ██  ██  ██  ██      ██   ██ ██   ██ ██ ██   ██ ██           ██     #
#      ██████    ████   ███████ ██   ██ ██   ██ ██ ██████  ███████ ███████     #
func                        ________OVERRIDES________              ()->void:pass

static func _static_init() -> void:
	config.budget_s = 0.25


func _title() -> String:
		return ""


func _description() -> String:
	return "The budget is shorter than the wait. The host reports timeout. The script host refuses this before the body."


func _run_test() -> int:
	await session.scene_tree.create_timer( 0.75 ).timeout
	return session.TEST_OK
