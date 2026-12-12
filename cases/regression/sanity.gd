@tool
extends TR_Case

## Extremely Simple Empty Case to show the shape of the test runner.

#      ██████  ██    ██ ███████ ██████  ██████  ██ ██████  ███████ ███████     #
#     ██    ██ ██    ██ ██      ██   ██ ██   ██ ██ ██   ██ ██      ██          #
#     ██    ██ ██    ██ █████   ██████  ██████  ██ ██   ██ █████   ███████     #
#     ██    ██  ██  ██  ██      ██   ██ ██   ██ ██ ██   ██ ██           ██     #
#      ██████    ████   ███████ ██   ██ ██   ██ ██ ██████  ███████ ███████     #
func                        ________OVERRIDES________              ()->void:pass

static func _features() -> int:
	return 0


func _title() -> String:
	return "Simple"


func _description() -> String:
	return "Empty Simple Case"


func _configure() -> void:
	return


func _setup() -> int:
	return OK


func _run_test() -> int:
	return OK


func _cleanup() -> int:
	return OK
