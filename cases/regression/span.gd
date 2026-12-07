@tool
extends TR_Case

## With a tree, one frame and a parented node pass, and a short budget times out.
## Without a tree, each of those bodies is refused.

const Drive = preload( "drive.gd" )


class Frame extends TR_Case:
	## The body awaits one process frame.
	static func features() -> int:
		return Flags.NEEDS_TREE

	func _title() -> String:
		return ""

	func _description() -> String:
		return ""

	func _run_test() -> int:
		await session.scene_tree.process_frame
		session.check( true, "frame" )
		return session.runcode


class Owned extends TR_Case:
	## Setup parents a node on the scene tree.
	static func features() -> int:
		return Flags.NEEDS_TREE

	var node: Node

	func _title() -> String:
		return ""

	func _description() -> String:
		return ""

	func _setup() -> Error:
		node = Node.new()
		node.name = "regression_span"
		session.scene_tree.root.add_child( node )
		return OK

	func _run_test() -> int:
		session.check( is_instance_valid( node ), "node" )
		session.check( node.get_parent() == session.scene_tree.root, "root" )
		return session.runcode

	func _cleanup() -> Error:
		if is_instance_valid( node ):
			node.free()
		node = null
		return OK


class Budget extends TR_Case:
	## The body waits on a scene-tree timer.
	static func features() -> int:
		return Flags.NEEDS_TREE

	func _title() -> String:
		return ""

	func _description() -> String:
		return ""

	static func _static_init() -> void:
		config.budget_s = 0.25

	func _run_test() -> int:
		await session.scene_tree.create_timer( 0.75 ).timeout
		return session.TEST_OK


static func _static_init() -> void:
	config.budget_s = 20.0


func _title() -> String:
		return ""


func _description() -> String:
	return "With a tree, one frame and a parented node pass, and a short budget times out. Without a tree, each of those bodies is refused."


func _run_test() -> int:
	var frame_word:Status = Status.REFUSED
	var owned_word:Status = Status.REFUSED
	var budget_word:Status = Status.REFUSED
	if session.scene_tree != null:
		frame_word = Status.PASS
		owned_word = Status.PASS
		budget_word = Status.TIMEOUT

	await _watch( Frame.new(), frame_word )
	await _watch( Owned.new(), owned_word )
	await _watch( Budget.new(), budget_word )
	return session.runcode


func _watch( body: TR_Case, expect:Status ) -> void:
	var got:int = await Drive.run( session, body )
	session.check( got == expect, str(Status.find_key(expect)) )
