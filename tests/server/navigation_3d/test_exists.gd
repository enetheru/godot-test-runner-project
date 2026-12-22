@tool
extends TR_Case

## NavigationServer3D is registered on the engine.

#      ██████  ██    ██ ███████ ██████  ██████  ██ ██████  ███████ ███████     #
#     ██    ██ ██    ██ ██      ██   ██ ██   ██ ██ ██   ██ ██      ██          #
#     ██    ██ ██    ██ █████   ██████  ██████  ██ ██   ██ █████   ███████     #
#     ██    ██  ██  ██  ██      ██   ██ ██   ██ ██ ██   ██ ██           ██     #
#      ██████    ████   ███████ ██   ██ ██   ██ ██ ██████  ███████ ███████     #
func                        ________OVERRIDES________              ()->void:pass

func _title() -> String:
		return ""


func _description() -> String:
	return "NavigationServer3D is registered on the engine."


func _run_test() -> int:
	session.TEST_TRUE( Engine.has_singleton( "NavigationServer3D" ), "NavigationServer3D exists" )
	return session.runcode
