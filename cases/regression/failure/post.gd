@tool
extends TR_Case

## The body passes. Post returns an error.
## The host reports fail.

class Gate extends TR_Hook:
	func _pre() -> Error:
		return OK


	func _post() -> Error:
		return FAILED


#      ██████  ██    ██ ███████ ██████  ██████  ██ ██████  ███████ ███████     #
#     ██    ██ ██    ██ ██      ██   ██ ██   ██ ██ ██   ██ ██      ██          #
#     ██    ██ ██    ██ █████   ██████  ██████  ██ ██   ██ █████   ███████     #
#     ██    ██  ██  ██  ██      ██   ██ ██   ██ ██ ██   ██ ██           ██     #
#      ██████    ████   ███████ ██   ██ ██   ██ ██ ██████  ███████ ███████     #
func                        ________OVERRIDES________              ()->void:pass

func _title() -> String:
		return ""


func _description() -> String:
	return "The body passes. Post returns an error. The host reports fail."


func _configure() -> void:
	session.hooks.append( Gate.new() )


func _run_test() -> int:
	return session.TEST_OK
