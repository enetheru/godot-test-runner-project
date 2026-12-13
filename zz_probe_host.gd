extends Node

const CaseSession = preload("uid://blrcpfnrs606p")
const RunHost = CaseSession.RunHost



func start() -> void:
	var scr: GDScript = load( "res://cases/regression/failure/return_code.gd" ) as GDScript
	print( "HOST start" )
	var note := FileAccess.open( "user://return_code_probe.txt", FileAccess.WRITE )
	if note != null:
		note.store_string( "start\n" )
		note.close()
	var ran: TR_Result = await CaseSession.run_editor( scr, get_tree(), RunHost.EDITOR, scr.resource_path, null )
	var line: String = "done status=%s code=%s out=%s\n" % [ ran.status, ran.runcode, ran.output ]
	print( "HOST ", line )
	note = FileAccess.open( "user://return_code_probe.txt", FileAccess.WRITE )
	if note != null:
		note.store_string( line )
		note.close()
	queue_free()
