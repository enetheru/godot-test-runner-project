@tool
extends TR_Strategy

## The body runs only when the project main scene was started.
## Any other scene refuses the child, and the row expects that refusal.


## Refuses unless the started scene is the project main scene.
class MainSceneCase extends TR_Case:
	## The session refuses this child unless the project main scene was started.
	static func features() -> int:
		return Flags.NEEDS_MAIN_SCENE


	func _title() -> String:
		return ""


	func _description() -> String:
		return ""


	func _run_test() -> int:
		session.check( session.main_scene_started, "main scene" )
		return session.runcode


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


# The child session refuses when the play host is the player scene, or when this process has no scene tree.
func _main_scene_started() -> bool:
	if CaseSession.player_scene:
		return false

	var loop:MainLoop = Engine.get_main_loop()
	if not ( loop is SceneTree ):
		return false

	var tree:SceneTree = loop as SceneTree
	return CaseSession.scene_is_main( tree )
