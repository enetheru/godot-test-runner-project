@tool
extends TR_Strategy

##[codeblock lang=text]
##│  ___ _           _
##│ / __| |_  ___ __| |__ ___
##│| (__| ' \/ -_) _| / /(_-<
##│ \___|_||_\___\__|_\_\/__/
##╰────────────────────────────
##[/codeblock]One child passes every comparison.
##
## One child passes every comparison.
## One child fails a comparison and returns pass.


class CheckCase extends TR_Case:
	# ██████  ██████   ██████  ██████  ███████ ██████  ████████ ██ ███████ ███████ #
	# ██   ██ ██   ██ ██    ██ ██   ██ ██      ██   ██    ██    ██ ██      ██      #
	# ██████  ██████  ██    ██ ██████  █████   ██████     ██    ██ █████   ███████ #
	# ██      ██   ██ ██    ██ ██      ██      ██   ██    ██    ██ ██           ██ #
	# ██      ██   ██  ██████  ██      ███████ ██   ██    ██    ██ ███████ ███████ #
	func                        ________PROPERTIES_______              ()->void:pass

	var fail_one:bool


	#      ██████  ██    ██ ███████ ██████  ██████  ██ ██████  ███████ ███████     #
	#     ██    ██ ██    ██ ██      ██   ██ ██   ██ ██ ██   ██ ██      ██          #
	#     ██    ██ ██    ██ █████   ██████  ██████  ██ ██   ██ █████   ███████     #
	#     ██    ██  ██  ██  ██      ██   ██ ██   ██ ██ ██   ██ ██           ██     #
	#      ██████    ████   ███████ ██   ██ ██   ██ ██ ██████  ███████ ███████     #
	func                        ________OVERRIDES________              ()->void:pass

	func _init( fail:bool ) -> void:
		fail_one = fail


	func _title() -> String:
		return ""


	func _description() -> String:
		return ""


	func _run_test() -> int:
		if fail_one:
			session.check( 1 + 1 == 2, "arithmetic" )
			session.check( 1 == 2, "one equals two" )
			session.check( true, "later check" )
			return OK

		var eq:int = session.TEST_EQ_RET( 1, 1, "eq" )
		session.TEST_EQ( "ok", "ok", "eq" )
		var approx:int = session.TEST_APPROX_RET( 0.3, 0.1 + 0.2, "approx" )
		session.TEST_APPROX( 0.3, 0.1 + 0.2, "approx" )
		var truth:int = session.TEST_TRUE_RET( true, "true" )
		session.TEST_TRUE( 1, "true" )
		var falsehood:int = session.TEST_FALSE_RET( false, "false" )
		session.TEST_FALSE( 0, "false" )
		var less:int = session.TEST_OP_RET( 1, OP_LESS, 2, "less" )
		session.TEST_OP( 1, OP_LESS, 2, "less" )
		session.check( eq == OK, "eq" )
		session.check( approx == OK, "approx" )
		session.check( truth == OK, "true" )
		session.check( falsehood == OK, "false" )
		session.check( less == OK, "less" )
		return session.runcode


#      ██████  ██    ██ ███████ ██████  ██████  ██ ██████  ███████ ███████     #
#     ██    ██ ██    ██ ██      ██   ██ ██   ██ ██ ██   ██ ██      ██          #
#     ██    ██ ██    ██ █████   ██████  ██████  ██ ██   ██ █████   ███████     #
#     ██    ██  ██  ██  ██      ██   ██ ██   ██ ██ ██   ██ ██           ██     #
#      ██████    ████   ███████ ██   ██ ██   ██ ██ ██████  ███████ ███████     #
func                        ________OVERRIDES________              ()->void:pass

func _title() -> String:
	return "Checks"


func _description() -> String:
	return "One child passes every comparison. " \
	+ "One child fails a comparison and returns pass."


func _children() -> Array:
	return [
		{
			"name": "Pass",
			"case": CheckCase.new( false ),
			"expect": Status.PASS,
		},
		{
			"name": "Fail",
			"case": CheckCase.new( true ),
			"expect": Status.FAIL,
		},
	]
