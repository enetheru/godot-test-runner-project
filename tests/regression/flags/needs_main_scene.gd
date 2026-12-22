@tool
extends TR_Strategy

##[codeblock lang=text]
##│ _  _            _      __  __      _        ___
##│| \| |___ ___ __| |___ |  \/  |__ _(_)_ _   / __| __ ___ _ _  ___
##│| .` / -_) -_) _` (_-< | |\/| / _` | | ' \  \__ \/ _/ -_) ' \/ -_)
##│|_|\_\___\___\__,_/__/ |_|  |_\__,_|_|_||_| |___/\__\___|_||_\___|
##╰────────────────────────────────────────────────────────────────────
##[/codeblock]The body runs only when the project main scene was started.
##
## The body runs only when the project main scene was started.
## Any other scene refuses the child, and the row expects that refusal.


## Refuses unless the started scene is the project main scene.
class MainSceneCase extends TR_Case:
	#      ██████  ██    ██ ███████ ██████  ██████  ██ ██████  ███████ ███████     #
	#     ██    ██ ██    ██ ██      ██   ██ ██   ██ ██ ██   ██ ██      ██          #
	#     ██    ██ ██    ██ █████   ██████  ██████  ██ ██   ██ █████   ███████     #
	#     ██    ██  ██  ██  ██      ██   ██ ██   ██ ██ ██   ██ ██           ██     #
	#      ██████    ████   ███████ ██   ██ ██   ██ ██ ██████  ███████ ███████     #
	func                        ________OVERRIDES________              ()->void:pass

	## The session refuses this child unless the project main scene was started.
	static func _features() -> int:
		return Flags.NEEDS_MAIN_SCENE


	func _title() -> String:
		return ""


	func _description() -> String:
		return ""


	func _run_test() -> int:
		session.check( session.main_scene_started, "main scene" )
		return session.runcode


#      ██████  ██    ██ ███████ ██████  ██████  ██ ██████  ███████ ███████     #
#     ██    ██ ██    ██ ██      ██   ██ ██   ██ ██ ██   ██ ██      ██          #
#     ██    ██ ██    ██ █████   ██████  ██████  ██ ██   ██ █████   ███████     #
#     ██    ██  ██  ██  ██      ██   ██ ██   ██ ██ ██   ██ ██           ██     #
#      ██████    ████   ███████ ██   ██ ██   ██ ██ ██████  ███████ ███████     #
func                        ________OVERRIDES________              ()->void:pass

func _title() -> String:
	return "MainScene"


func _description() -> String:
	return "The body runs only when the project main scene was started. " \
	+ "Any other scene refuses the case."


func _children() -> Array:
	var wanted:Status = Status.PASS if _main_scene_started() else Status.REFUSED
	return [
		{
			"name": "MainScene",
			"case": MainSceneCase.new(),
			"expect": wanted,
		},
	]


#       ██ ███    ██ ████████ ███████ ██████  ███    ██  █████  ██             #
#       ██ ████   ██    ██    ██      ██   ██ ████   ██ ██   ██ ██             #
#       ██ ██ ██  ██    ██    █████   ██████  ██ ██  ██ ███████ ██             #
#       ██ ██  ██ ██    ██    ██      ██   ██ ██  ██ ██ ██   ██ ██             #
#       ██ ██   ████    ██    ███████ ██   ██ ██   ████ ██   ██ ███████        #
func                        ________INTERNAL_________              ()->void:pass

# The child session refuses when the play host is the player scene, or when this process has no scene tree.
func _main_scene_started() -> bool:
	if CaseSession.player_scene:
		return false

	var loop:MainLoop = Engine.get_main_loop()
	if not ( loop is SceneTree ):
		return false

	var tree:SceneTree = loop as SceneTree
	return CaseSession.scene_is_main( tree )
