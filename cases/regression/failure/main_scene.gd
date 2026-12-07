@tool
extends TR_Case

## The editor dock and the script host refuse this before the body.
## A play of the project main scene runs the check.

#      ██████  ██    ██ ███████ ██████  ██████  ██ ██████  ███████ ███████     #
#     ██    ██ ██    ██ ██      ██   ██ ██   ██ ██ ██   ██ ██      ██          #
#     ██    ██ ██    ██ █████   ██████  ██████  ██ ██   ██ █████   ███████     #
#     ██    ██  ██  ██  ██      ██   ██ ██   ██ ██ ██   ██ ██           ██     #
#      ██████    ████   ███████ ██   ██ ██   ██ ██ ██████  ███████ ███████     #
func                        ________OVERRIDES________              ()->void:pass

## The body checks that the project main scene is current.
static func features() -> int:
	return Flags.NEEDS_MAIN_SCENE


func _title() -> String:
		return ""


func _description() -> String:
	return "The editor dock and the script host refuse this before the body. A play of the project main scene runs the check."


func _run_test() -> int:
	session.check( session.main_scene_started, "main scene" )
	return session.runcode
