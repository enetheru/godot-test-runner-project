@tool
extends TR_Case

## A hook folder with require.cfg stays unloaded when that engine class is missing.

#      ██████  ██    ██ ███████ ██████  ██████  ██ ██████  ███████ ███████     #
#     ██    ██ ██    ██ ██      ██   ██ ██   ██ ██ ██   ██ ██      ██          #
#     ██    ██ ██    ██ █████   ██████  ██████  ██ ██   ██ █████   ███████     #
#     ██    ██  ██  ██  ██      ██   ██ ██   ██ ██ ██   ██ ██           ██     #
#      ██████    ████   ███████ ██   ██ ██   ██ ██ ██████  ███████ ███████     #
func                        ________OVERRIDES________              ()->void:pass

const _HookRequire = preload( "res://addons/enetheru.test-runner/runner/hook_require.gd" )

const _ABSENT_DIR:String = "res://addons/enetheru.test-runner/hooks/RequireAbsent"
const _ABSENT_SCRIPT:String = "res://addons/enetheru.test-runner/hooks/RequireAbsent/stay_out.gd"
const _TRACY_DIR:String = "res://addons/enetheru.test-runner/hooks/Tracy"
const _TRACY_SCRIPT:String = "res://addons/enetheru.test-runner/hooks/Tracy/TracyCapture.gd"


func _title() -> String:
	return ""


func _description() -> String:
	return "require.cfg leaves a hook folder unloaded when its engine class is missing."


func _run_test() -> int:
	TR_Opts.scan_hooks()
	var declined:Dictionary = _HookRequire.declined()
	var paths:PackedStringArray = TR_Opts.hook_paths()

	session.TEST_EQ( &"TROptsRequireAbsent", declined.get( _ABSENT_DIR, &"" ), "absent class" )
	session.TEST_FALSE( paths.has( _ABSENT_SCRIPT ), "absent script was not loaded" )

	if ClassDB.class_exists( &"Profiler" ):
		session.TEST_FALSE( declined.has( _TRACY_DIR ), "Tracy class is in this binary" )
		session.TEST_TRUE( paths.has( _TRACY_SCRIPT ), "TracyCapture scanned" )
	else:
		session.TEST_EQ( &"Profiler", declined.get( _TRACY_DIR, &"" ), "Tracy class" )
		session.TEST_FALSE( paths.has( _TRACY_SCRIPT ), "TracyCapture was not loaded" )

	return session.runcode
