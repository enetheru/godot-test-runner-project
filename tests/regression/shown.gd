@tool
extends TR_Case

## The shown list keeps the latest file for each launch, and a saved run still has its children.

const Service = preload( "uid://dmaf85hvsuhon" )
const PlayVariant = preload("uid://cyi5moua4b0el")

const _SHOWN:String = "user://test_runner_shown_probe.json"
const _PROBE_DIR:String = "user://test_runner_shown_probe"
const _PATH_A:String = "res://tests/regression/shown_a.gd"
const _PATH_B:String = "res://tests/regression/shown_b.gd"
const _HOOK:String = "res://addons/enetheru.test-runner/hooks/Tracy/TracyCapture.gd"

var _made:Array[String] = []
var _probe_root:String = ""


#      ██████  ██    ██ ███████ ██████  ██████  ██ ██████  ███████ ███████     #
#     ██    ██ ██    ██ ██      ██   ██ ██   ██ ██ ██   ██ ██      ██          #
#     ██    ██ ██    ██ █████   ██████  ██████  ██ ██   ██ █████   ███████     #
#     ██    ██  ██  ██  ██      ██   ██ ██   ██ ██ ██   ██ ██           ██     #
#      ██████    ████   ███████ ██   ██ ██   ██ ██ ██████  ███████ ███████     #
func                        ________OVERRIDES________              ()->void:pass

## Every host can run this probe.
static func _features() -> int:
	return 0


## Name on the result card.
func _title() -> String:
	return "Shown"


## The result card opens this text.
func _description() -> String:
	return "A reload reads the cases that were on screen, including strategy children."


## The shown list keeps one file per launch and drops a case on forget.
func _run_test() -> int:
	var listed:String = Service.shown_path().replace( "\\", "/" )
	var expected:String = TR_Opts.output_folder().path_join( "test_runner_shown.json" ).replace( "\\", "/" )
	session.check( listed == expected, "shown list sits in the output folder" )
	Service.clear_shown( _SHOWN )
	var root:String = ProjectSettings.globalize_path( _PROBE_DIR )
	var made_dir:Error = DirAccess.make_dir_recursive_absolute( root )
	if made_dir != OK and not DirAccess.dir_exists_absolute( root ):
		session.check( false, "probe folder" )
		return session.runcode

	_probe_root = root
	var editor_id:int = CaseSession.launch_id_for_host( PlayVariant.Host.EDITOR )
	var script_id:int = CaseSession.launch_id_for_host( PlayVariant.Host.SCRIPT )
	var play_id:int = CaseSession.launch_id_for_host( PlayVariant.Host.PLAY )
	var first:String = _write_run( root.path_join( "one.json" ), _PATH_A, editor_id, "one" )
	var second:String = _write_run( root.path_join( "two.json" ), _PATH_A, script_id, "two" )
	var third:String = _write_run( root.path_join( "three.json" ), _PATH_A, editor_id, "three" )
	var fourth:String = _write_run( root.path_join( "four.json" ), _PATH_B, play_id, "four" )
	if first == "" or second == "" or third == "" or fourth == "":
		return session.runcode

	Service.remember_shown( _PATH_A, editor_id, first, _SHOWN )
	Service.remember_shown( _PATH_A, script_id, second, _SHOWN )
	Service.remember_shown( _PATH_A, editor_id, third, _SHOWN )
	Service.remember_shown( _PATH_B, play_id, fourth, _SHOWN )

	var runs:Array = Service.shown_runs( _SHOWN )
	session.check( runs.size() == 3, "latest launch of each case" )
	if runs.size() == 3 \
	and runs[ 0 ] is Dictionary \
	and runs[ 1 ] is Dictionary \
	and runs[ 2 ] is Dictionary:
		var editorscript:Dictionary = runs[ 0 ]
		var headless:Dictionary = runs[ 1 ]
		var other:Dictionary = runs[ 2 ]
		_check_latest( editorscript, headless, other )

	Service.forget_shown( _PATH_A, _SHOWN )
	var left:Array = Service.shown_runs( _SHOWN )
	session.check( left.size() == 1, "forget drops the case" )
	if left.size() == 1 and left[ 0 ] is Dictionary:
		var kept:Dictionary = left[ 0 ]
		session.check( str( kept.get( &"path", "" ) ) == _PATH_B, "the other case remains" )

	Service.clear_shown( _SHOWN )
	session.check( Service.shown_runs( _SHOWN ).is_empty(), "clear leaves nothing" )
	Service.remember_shown( _PATH_A, editor_id, root.path_join( "missing.json" ), _SHOWN )
	session.check( Service.shown_runs( _SHOWN ).is_empty(), "a missing file is skipped" )
	return session.runcode


## Delete the probe files and the probe list.
func _cleanup() -> int:
	for made:String in _made:
		var removed:Error = DirAccess.remove_absolute( made )
		if removed != OK and FileAccess.file_exists( made ):
			session.check( false, "could not delete the probe file" )

	_made.clear()
	if _probe_root != "" and DirAccess.dir_exists_absolute( _probe_root ):
		var removed_dir:Error = DirAccess.remove_absolute( _probe_root )
		if removed_dir != OK and DirAccess.dir_exists_absolute( _probe_root ):
			session.check( false, "could not delete the probe folder" )

	if FileAccess.file_exists( _SHOWN ):
		var removed_list:Error = DirAccess.remove_absolute( ProjectSettings.globalize_path( _SHOWN ) )
		if removed_list != OK and FileAccess.file_exists( _SHOWN ):
			session.check( false, "could not delete the shown list" )

	return OK


# The editorscript cell is the replacement. Headless and the other case stay beside it.
func _check_latest( editorscript:Dictionary, headless:Dictionary, other:Dictionary ) -> void:
	session.check( str( editorscript.get( &"path", "" ) ) == _PATH_A, "first case stays first" )
	var row_v:Variant = editorscript.get( &"row", null )
	if not row_v is TR_Result:
		session.check( false, "editorscript row" )
		return

	var row:TR_Result = row_v
	session.check( "\n".join( TR_Result.plain( row.output ) ) == "three", "rerun keeps the latest file" )
	session.check( row.children.size() == 1, "child survived" )
	if row.children.size() == 1:
		session.check( row.children[ 0 ].title == "Child", "child title" )

	session.check( row.hooks.size() == 1, "hook survived" )
	session.check( row.phases.size() == 1, "phase survived" )
	var headless_id:Variant = headless.get( &"launch", -1 )
	var headless_launch:int = -1
	if headless_id is int:
		headless_launch = headless_id
	elif headless_id is float:
		var headless_number:float = headless_id
		headless_launch = int( headless_number )
	session.check( headless_launch == CaseSession.launch_id_for_host( PlayVariant.Host.SCRIPT ), "headless launch" )
	session.check( str( other.get( &"path", "" ) ) == _PATH_B, "second case" )


# One result file. Empty when the write fails.
func _write_run( file_path:String, script_path:String, launch:int, token:String ) -> String:
	var row:TR_Result = TR_Result.new()
	row.path = script_path
	row.status = CaseSession.Status.PASS
	row.runcode = OK
	row.launch = launch
	row.phase = CaseSession.Phase.RUN
	row.output.append( TR_Result.mark( token ) )
	row.phases.append( {
		&"name": "run",
		&"duration": 1.0,
		&"code": OK,
		&"msec": 1,
	} )
	var _hooked:bool = row.hooks.append( _HOOK )
	var child:TR_Result = TR_Result.new()
	child.path = script_path
	child.title = "Child"
	child.status = CaseSession.Status.FAIL
	child.runcode = FAILED
	row.children.append( child )
	var entry:Dictionary = Service.stored_entry( script_path, row, "Regression" )
	if not _write_file( file_path, { &"ok": true, &"tests": [ entry ] } ):
		return ""

	return file_path


# [param results] is the batch object [method Service.result_from_file] reads.
func _write_file( file_path:String, results:Dictionary ) -> bool:
	var parent:String = file_path.get_base_dir()
	var made_dir:Error = DirAccess.make_dir_recursive_absolute( parent )
	if made_dir != OK and not DirAccess.dir_exists_absolute( parent ):
		session.check( false, "could not create the probe folder" )
		return false

	var access:FileAccess = FileAccess.open( file_path, FileAccess.WRITE )
	if access == null:
		session.check( false, "could not write the probe file" )
		return false

	var stored:bool = access.store_string( JSON.stringify( results, "\t" ) )
	access.close()
	if not stored:
		session.check( false, "could not write the probe file" )
		return false

	_made.append( file_path )
	return true
