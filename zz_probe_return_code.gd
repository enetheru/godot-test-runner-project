extends EditorScript

const CaseSession = preload("uid://blrcpfnrs606p")
const RunHost = CaseSession.RunHost


class Probe extends RefCounted:

	var session: CaseSession

	func on_finished() -> void:
		print( "PROBE finished status=", session.status, " code=", session.runcode, " left=", session._left, " leaving=", session._leaving, " step=", session._step_open )

	func on_tick() -> void:
		print( "PROBE tick status=", session.status, " left=", session._left, " leaving=", session._leaving, " step=", session._step_open, " body=", session._body_started )


func _run() -> void:
	var tree: SceneTree = EditorInterface.get_base_control().get_tree()
	var scr: GDScript = load( "res://cases/regression/failure/return_code.gd" ) as GDScript
	var probe := Probe.new()
	tree.root.set_meta( &"return_code_probe", probe )
	var session := CaseSession.new()
	probe.session = session
	session.host = RunHost.EDITOR
	session.attach_tree( tree )
	var body: TR_Case = session.instantiate( scr )
	session.finished.connect( probe.on_finished )
	print( "PROBE start" )
	session.run( body )
	var timer: SceneTreeTimer = tree.create_timer( 1.0 )
	timer.timeout.connect( probe.on_tick )
