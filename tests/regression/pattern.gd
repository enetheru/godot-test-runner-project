@tool
extends TR_Case

## Reserve result paths under a probe folder, write a dummy for each pattern, and delete them.

#      ██████  ██    ██ ███████ ██████  ██████  ██ ██████  ███████ ███████     #
#     ██    ██ ██    ██ ██      ██   ██ ██   ██ ██ ██   ██ ██      ██          #
#     ██    ██ ██    ██ █████   ██████  ██████  ██ ██   ██ █████   ███████     #
#     ██    ██  ██  ██  ██      ██   ██ ██   ██ ██ ██   ██ ██           ██     #
#      ██████    ████   ███████ ██   ██ ██   ██ ██ ██████  ███████ ███████     #
func                        ________OVERRIDES________              ()->void:pass

const _PROBE_DIR:String = "user://test_runner_pattern_probe"
const _SCRIPT:String = "res://cases/regression/probe.gd"
const _RUNNER:String = "editorscript"

var _saved_dir:String = ""
var _saved_pattern:String = ""
var _saved:bool = false
var _probe_root:String = ""
var _made:Array[String] = []


static func _features() -> int:
	return 0


func _title() -> String:
	return "Pattern"


func _description() -> String:
	return "Result paths follow the pattern, land in the output folder, and number a second file in the same second."


func _configure() -> void:
	var opts:TR_Opts = TR_Opts.shared()
	if opts == null:
		return
	_saved_dir = opts.output
	_saved_pattern = opts.output_file_pattern
	_saved = true


func _run_test() -> int:
	var opts:TR_Opts = TR_Opts.shared()
	if opts == null:
		session.check( false, "options are missing" )
		return session.runcode

	opts.output = _PROBE_DIR
	_probe_root = TR_Opts.output_folder()

	opts.output_file_pattern = "{dir}/{name}/{runner}/{time}"
	var folded:String = CaseSession.reserve_result( _SCRIPT, _RUNNER )
	var folded_norm:String = folded.replace( "\\", "/" )
	var root_norm:String = _probe_root.replace( "\\", "/" )
	session.check( folded.is_absolute_path(), "folded path is absolute" )
	session.check( folded_norm.begins_with( root_norm + "/" ), "folded path is inside the probe folder" )
	session.check(
			folded_norm.contains( "/cases/regression/probe/%s/" % _RUNNER ),
			"folded path keeps the script folders" )
	_touch( folded )

	opts.output_file_pattern = "{flat}_{runner}_{time}"
	var flat:String = CaseSession.reserve_result( _SCRIPT, _RUNNER )
	var flat_name:String = flat.get_file()
	var flat_dir:String = flat.get_base_dir().replace( "\\", "/" )
	session.check( flat.is_absolute_path(), "flat path is absolute" )
	session.check( flat_dir == root_norm, "flat file sits in the probe folder" )
	session.check(
			flat_name.begins_with( "cases-regression-probe_%s_" % _RUNNER ),
			"flat name joins the folders with dashes" )
	_touch( flat )

	_clash()

	opts.output_file_pattern = "{dir}/../{name}"
	var refused:String = CaseSession.reserve_result( _SCRIPT, _RUNNER )
	session.check( refused.is_empty(), "a pattern that climbs out is refused" )
	return session.runcode


func _cleanup() -> int:
	_wipe()
	var opts:TR_Opts = TR_Opts.shared()
	if opts != null and _saved:
		opts.output = _saved_dir
		opts.output_file_pattern = _saved_pattern
	return OK


# Write one dummy json and remember it for cleanup.
func _touch( path:String ) -> void:
	if path.is_empty():
		session.check( false, "refused path has no file" )
		return

	var file_path:String = path + ".json"
	var parent:String = file_path.get_base_dir()
	var made_dir:Error = DirAccess.make_dir_recursive_absolute( parent )
	if made_dir != OK and not DirAccess.dir_exists_absolute( parent ):
		session.check( false, "could not create the dummy folder" )
		return

	var access:FileAccess = FileAccess.open( file_path, FileAccess.WRITE )
	if access == null:
		session.check( false, "could not write the dummy" )
		return

	var stored:bool = access.store_string( "probe" )
	access.close()
	if not stored:
		session.check( false, "could not write the dummy" )
		return
	_made.append( file_path )
	session.check( FileAccess.file_exists( file_path ), "dummy exists" )


# The stamp is one second. Try until two reserves share that second.
func _clash() -> void:
	var opts:TR_Opts = TR_Opts.shared()
	opts.output_file_pattern = "{name}_{time}"
	var saw:bool = false
	for _attempt:int in 5:
		var first:String = CaseSession.reserve_result( _SCRIPT, _RUNNER )
		if first.is_empty():
			session.check( false, "clash path was refused" )
			return

		_touch( first )
		var second:String = CaseSession.reserve_result( _SCRIPT, _RUNNER )
		if second == first + "_2":
			saw = true
			break

		_drop( first + ".json" )

	session.check( saw, "a second file in the same second is numbered" )


func _drop( file_path:String ) -> void:
	var removed:Error = DirAccess.remove_absolute( file_path )
	if removed != OK and FileAccess.file_exists( file_path ):
		session.check( false, "could not delete the dummy" )
		return
	var kept:Array[String] = []
	for made:String in _made:
		if made != file_path:
			kept.append( made )
	_made = kept


func _wipe() -> void:
	for made:String in _made:
		var removed:Error = DirAccess.remove_absolute( made )
		if removed != OK and FileAccess.file_exists( made ):
			session.check( false, "could not delete the dummy" )
	_made.clear()
	if _probe_root.is_empty():
		return
	_remove_empty( _probe_root )


func _remove_empty( folder:String ) -> void:
	var dir:DirAccess = DirAccess.open( folder )
	if dir == null:
		return

	for sub:String in dir.get_directories():
		_remove_empty( folder.path_join( sub ) )
	if dir.get_files().is_empty() and dir.get_directories().is_empty():
		var removed:Error = DirAccess.remove_absolute( folder )
		if removed != OK and DirAccess.dir_exists_absolute( folder ):
			session.check( false, "could not delete the probe folder" )
