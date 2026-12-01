@tool
extends TR_Case

## NavigationServer2D is registered on the engine.

#      ██████  ██    ██ ███████ ██████  ██████  ██ ██████  ███████ ███████     #
#     ██    ██ ██    ██ ██      ██   ██ ██   ██ ██ ██   ██ ██      ██          #
#     ██    ██ ██    ██ █████   ██████  ██████  ██ ██   ██ █████   ███████     #
#     ██    ██  ██  ██  ██      ██   ██ ██   ██ ██ ██   ██ ██           ██     #
#      ██████    ████   ███████ ██   ██ ██   ██ ██ ██████  ███████ ███████     #
func                        ________OVERRIDES________              ()->void:pass

func _title() -> String:
		return ""


func _description() -> String:
	return "NavigationServer2D is registered on the engine."


func _run_test() -> int:
	session.TEST_TRUE( Engine.has_singleton( "NavigationServer2D" ), "NavigationServer2D exists" )
	return session.runcode
