@tool
extends TR_Case

## A play variant keeps a launch id, and a release pack refuses an assert case.

const PlayVariant = preload("uid://cyi5moua4b0el")

var _saved:Array[PlayVariant] = []


#      ██████  ██    ██ ███████ ██████  ██████  ██ ██████  ███████ ███████     #
#     ██    ██ ██    ██ ██      ██   ██ ██   ██ ██ ██   ██ ██      ██          #
#     ██    ██ ██    ██ █████   ██████  ██████  ██ ██   ██ █████   ███████     #
#     ██    ██  ██  ██  ██      ██   ██ ██   ██ ██ ██   ██ ██           ██     #
#      ██████    ████   ███████ ██   ██ ██   ██ ██ ██████  ███████ ███████     #
func                        ________OVERRIDES________              ()->void:pass

static func _features() -> int:
	return 0


## Name on the result card.
func _title() -> String:
	return "Play variant"


## The result card opens this text.
func _description() -> String:
	return "An added play binary keeps its launch id and its token."


## A new row is another launch. The current editor rows stay first.
func _run_test() -> int:
	var opts:TR_Opts = TR_Opts.shared()
	if opts == null:
		session.check( false, "options" )
		return session.runcode

	opts.ensure_play_variants()
	_saved = opts.play_variants.duplicate()
	var extra:PlayVariant = PlayVariant.new()
	extra.resource_name = "custom_pack"
	extra.label = "Custom Pack"
	extra.build = PlayVariant.Build.RELEASE
	var rows:Array[PlayVariant] = []
	for item:PlayVariant in _saved:
		rows.append( item )
	rows.append( extra )
	opts.play_variants = rows

	var editor_row:PlayVariant = CaseSession.variant_for_host( PlayVariant.Host.EDITOR )
	var play_row:PlayVariant = CaseSession.variant_for_host( PlayVariant.Host.PLAY )
	var script_row:PlayVariant = CaseSession.variant_for_host( PlayVariant.Host.SCRIPT )
	session.check( editor_row != null and play_row != null and script_row != null, "current editor rows exist" )
	if editor_row == null or play_row == null or script_row == null:
		return session.runcode
	session.check( extra.launch_id >= 0 and extra.launch_id != editor_row.launch_id, "a new row gets its own launch id" )
	session.check( extra.resource_name == "custom_pack", "the resource name is the token" )
	var defn:CaseSession.LaunchDef = CaseSession.launch_def( extra.launch_id )
	session.check( defn.token == extra.resource_name, "the result name is the resource name" )
	session.check( defn.host == CaseSession.RunHost.PLAY, "a variant runs as play" )
	var order:Array[int] = CaseSession.launch_order()
	session.check( order.has( extra.launch_id ), "the launch list includes the row" )
	session.check( order.size() >= 3, "the current editor rows are present" )
	session.check( order[ 0 ] == editor_row.launch_id, "EditorScript is first" )
	session.check( order[ 1 ] == play_row.launch_id, "Play is second" )
	session.check( order[ 2 ] == script_row.launch_id, "ScriptHost is third" )
	session.check( order.find( script_row.launch_id ) < order.find( extra.launch_id ), "added rows follow the current editor" )
	var editor_def:CaseSession.LaunchDef = CaseSession.launch_def( editor_row.launch_id )
	session.check( editor_def.host == CaseSession.RunHost.EDITOR, "EditorScript stays on the editor" )
	session.check( editor_def.token == "editorscript", "EditorScript keeps its token" )
	session.check( editor_def.name == "(Current Editor) EditorScript", "EditorScript names the current editor" )
	var headless_def:CaseSession.LaunchDef = CaseSession.launch_def( script_row.launch_id )
	session.check( headless_def.host == CaseSession.RunHost.SCRIPT, "ScriptHost stays on the script host" )
	session.check( headless_def.name == "(Current Editor) ScriptHost", "ScriptHost names the current editor" )
	session.check( editor_row != null and editor_row.read_only, "EditorScript is locked" )
	var stripped:Array[PlayVariant] = []
	for item:PlayVariant in opts.play_variants:
		if item != null and not item.read_only:
			stripped.append( item )
	opts.play_variants = stripped
	var restored:Array[int] = CaseSession.launch_order()
	var restored_editor:PlayVariant = CaseSession.variant_for_host( PlayVariant.Host.EDITOR )
	var restored_play:PlayVariant = CaseSession.variant_for_host( PlayVariant.Host.PLAY )
	var restored_script:PlayVariant = CaseSession.variant_for_host( PlayVariant.Host.SCRIPT )
	session.check( restored_editor != null and restored_play != null and restored_script != null, "the current editor rows come back" )
	if restored_editor == null or restored_play == null or restored_script == null:
		return session.runcode
	session.check( restored.size() >= 3 and restored[ 0 ] == restored_editor.launch_id, "EditorScript stays first" )
	session.check( restored[ 1 ] == restored_play.launch_id, "Play stays second" )
	session.check( restored[ 2 ] == restored_script.launch_id, "ScriptHost stays third" )
	session.check( restored.find( restored_script.launch_id ) < restored.find( extra.launch_id ), "the added row stays after the current editor" )
	session.check( not CaseSession.running_allows( extra.launch_id, TR_Case.Flags.ASSERT ), "a release pack drops an assert case" )
	extra.build = PlayVariant.Build.DEBUG
	session.check( CaseSession.running_allows( extra.launch_id, TR_Case.Flags.ASSERT ), "a debug pack runs an assert case" )
	return session.runcode


## Put the play rows back.
func _cleanup() -> int:
	var opts:TR_Opts = TR_Opts.shared()
	if opts != null:
		opts.play_variants = _saved
	return OK
