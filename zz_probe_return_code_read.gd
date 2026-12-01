extends EditorScript


func _run() -> void:
	var tree: SceneTree = EditorInterface.get_base_control().get_tree()
	var host := Node.new()
	host.set_script( load( "res://zz_probe_host.gd" ) )
	host.name = "ReturnCodeProbeHost"
	tree.root.add_child( host )
	host.start()
	print( "PROBE host armed" )
