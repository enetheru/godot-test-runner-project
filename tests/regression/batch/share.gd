@tool
extends TR_Case

## Cases that can share a launch share one. An own-process case is alone.
## A window case does not share with a headless case.

const StrategySession = preload( "res://addons/enetheru.test-runner/runner/strategy_session.gd" )


func _title() -> String:
	return ""


func _description() -> String:
	return "Cases that can share a launch share one. An own-process case is alone. A window case does not share with a headless case."


func _run_test() -> int:
	var folder:String = "res://tests/regression/batch"
	var share:String = folder.path_join( "share.gd" )
	var own:String = folder.path_join( "own_process.gd" )
	var window:String = folder.path_join( "window.gd" )
	var child:String = "res://tests/regression/flags/strategy_child.gd"

	session.check( CaseSession.owns_process( own ), "own flag" )
	session.check( not CaseSession.owns_process( share ), "share flag" )
	session.check( not CaseSession.owns_process( window ), "window flag" )
	session.check( not CaseSession.owns_process( folder ), "folder flag" )
	session.check( CaseSession.batch_needs_window( PackedStringArray( [ window ] ) ), "window bit" )
	session.check( not CaseSession.batch_needs_window( PackedStringArray( [ share ] ) ), "share bit" )
	var listed:PackedStringArray = DirAccess.get_files_at( folder )
	var rows:PackedStringArray = PackedStringArray( StrategySession.row_files( folder ) )
	var folder_window:bool = CaseSession.batch_needs_window( PackedStringArray( [ folder ] ) )
	session.check( folder_window, "folder bit files=[%s] rows=[%s]" % [
		", ".join( listed ),
		", ".join( rows ),
	] )
	session.check( CaseSession.is_case_path( child ), "strategy child" )
	session.check( not StrategySession.is_row_name( child.get_base_dir(), child.get_file() ), "omitted" )

	var paths:PackedStringArray = PackedStringArray( [ share, own, share, window ] )
	var batches:Array[PackedStringArray] = CaseSession.launch_batches( paths )
	session.check( batches.size() == 3, "three launches" )
	if batches.size() == 3:
		session.check( batches[ 0 ].size() == 2 and batches[ 0 ][ 0 ] == share and batches[ 0 ][ 1 ] == share, "shares across own" )
		session.check( batches[ 1 ].size() == 1 and batches[ 1 ][ 0 ] == own, "own launch" )
		session.check( batches[ 2 ].size() == 1 and batches[ 2 ][ 0 ] == window, "window launch" )

	var together:PackedStringArray = PackedStringArray( [ share, share ] )
	var one:Array[PackedStringArray] = CaseSession.launch_batches( together )
	session.check( one.size() == 1 and one[ 0 ].size() == 2, "shares together" )

	var bridged:PackedStringArray = PackedStringArray( [ share, window, share, window ] )
	var joined:Array[PackedStringArray] = CaseSession.launch_batches( bridged )
	session.check( joined.size() == 2, "window does not split shares" )
	if joined.size() == 2:
		session.check( joined[ 0 ].size() == 2 and joined[ 1 ].size() == 2, "both kinds joined" )

	var owns:PackedStringArray = PackedStringArray( [ own, share, own ] )
	var apart:Array[PackedStringArray] = CaseSession.launch_batches( owns )
	session.check( apart.size() == 3, "each own stays apart" )
	if apart.size() == 3:
		session.check( apart[ 0 ][ 0 ] == own and apart[ 1 ][ 0 ] == share and apart[ 2 ][ 0 ] == own, "own share own" )

	var beside:PackedStringArray = PackedStringArray( [ share, folder ] )
	var split:Array[PackedStringArray] = CaseSession.launch_batches( beside )
	var shown:PackedStringArray = PackedStringArray()
	for group:PackedStringArray in split:
		var _added:bool = shown.append( "[%s]" % ", ".join( group ) )
	session.check( split.size() == 2, "folder opens a window groups=%d %s" % [
		split.size(),
		" ".join( shown ),
	] )
	return session.runcode
