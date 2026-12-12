@tool
extends TR_Strategy

##[codeblock lang=text]
##│   _                   _     ___     _ _
##│  /_\   ______ ___ _ _| |_  | __|_ _(_) |
##│ / _ \ (_-<_-</ -_) '_|  _| | _/ _` | | |
##│/_/ \_\/__/__/\___|_|  \__| |_|\__,_|_|_|
##╰───────────────────────────────────────────
##[/codeblock]Each child asserts during one phase and returns OK.
##
## Description.
##[br][br]
## More detail…
## The host reports fail.
## Release play drops [code]assert[/code], so this strategy stays off that host.


class Gate extends TR_Hook:
	# ██████  ██████   ██████  ██████  ███████ ██████  ████████ ██ ███████ ███████ #
	# ██   ██ ██   ██ ██    ██ ██   ██ ██      ██   ██    ██    ██ ██      ██      #
	# ██████  ██████  ██    ██ ██████  █████   ██████     ██    ██ █████   ███████ #
	# ██      ██   ██ ██    ██ ██      ██      ██   ██    ██    ██ ██           ██ #
	# ██      ██   ██  ██████  ██      ███████ ██   ██    ██    ██ ███████ ███████ #
	func                        ________PROPERTIES_______              ()->void:pass


	var assert_when:int


	#      ██████  ██    ██ ███████ ██████  ██████  ██ ██████  ███████ ███████     #
	#     ██    ██ ██    ██ ██      ██   ██ ██   ██ ██ ██   ██ ██      ██          #
	#     ██    ██ ██    ██ █████   ██████  ██████  ██ ██   ██ █████   ███████     #
	#     ██    ██  ██  ██  ██      ██   ██ ██   ██ ██ ██   ██ ██           ██     #
	#      ██████    ████   ███████ ██   ██ ██   ██ ██ ██████  ███████ ███████     #
	func                        ________OVERRIDES________              ()->void:pass


	func _pre() -> Error:
		if assert_when == CaseSession.Phase.PRE:
			assert(false)

		return OK


	func _post() -> Error:
		if assert_when == CaseSession.Phase.POST:
			assert(false)

		return OK


class AssertCase extends TR_Case:
	# ██████  ██████   ██████  ██████  ███████ ██████  ████████ ██ ███████ ███████ #
	# ██   ██ ██   ██ ██    ██ ██   ██ ██      ██   ██    ██    ██ ██      ██      #
	# ██████  ██████  ██    ██ ██████  █████   ██████     ██    ██ █████   ███████ #
	# ██      ██   ██ ██    ██ ██      ██      ██   ██    ██    ██ ██           ██ #
	# ██      ██   ██  ██████  ██      ███████ ██   ██    ██    ██ ███████ ███████ #
	func                        ________PROPERTIES_______              ()->void:pass


	var assert_when:int


	#      ██████  ██    ██ ███████ ██████  ██████  ██ ██████  ███████ ███████     #
	#     ██    ██ ██    ██ ██      ██   ██ ██   ██ ██ ██   ██ ██      ██          #
	#     ██    ██ ██    ██ █████   ██████  ██████  ██ ██   ██ █████   ███████     #
	#     ██    ██  ██  ██  ██      ██   ██ ██   ██ ██ ██   ██ ██           ██     #
	#      ██████    ████   ███████ ██   ██ ██   ██ ██ ██████  ███████ ███████     #
	func                        ________OVERRIDES________              ()->void:pass


	func _init( phase:int ) -> void:
		assert_when = phase


	func _title() -> String:
		return ""


	func _description() -> String:
		return ""


	func _configure() -> void:
		if assert_when != CaseSession.Phase.PRE and assert_when != CaseSession.Phase.POST:
			return

		var gate := Gate.new()
		gate.assert_when = assert_when
		session.hooks.append( gate )


	func _setup() -> int:
		if assert_when == CaseSession.Phase.SETUP:
			assert(false)

		return OK


	func _run_test() -> int:
		if assert_when == CaseSession.Phase.RUN:
			assert(false)

		return OK


	func _cleanup() -> int:
		if assert_when == CaseSession.Phase.CLEANUP:
			assert(false)

		return OK


#      ██████  ██    ██ ███████ ██████  ██████  ██ ██████  ███████ ███████     #
#     ██    ██ ██    ██ ██      ██   ██ ██   ██ ██ ██   ██ ██      ██          #
#     ██    ██ ██    ██ █████   ██████  ██████  ██ ██   ██ █████   ███████     #
#     ██    ██  ██  ██  ██      ██   ██ ██   ██ ██ ██   ██ ██           ██     #
#      ██████    ████   ███████ ██   ██ ██   ██ ██ ██████  ███████ ███████     #
func                        ________OVERRIDES________              ()->void:pass

static func _features() -> int:
	return TR_Case.Flags.ASSERT


func _title() -> String:
	return "PhaseAssert"


func _description() -> String:
	return "Each child asserts during one phase and returns OK. " \
	+ "The host reports fail."


func _children() -> Array:
	return [
		{
			"name": "PreAssert",
			"case": AssertCase.new( CaseSession.Phase.PRE ),
			"expect": Status.FAIL,
			"hook_plant": true,
		},
		{
			"name": "SetupAssert",
			"case": AssertCase.new( CaseSession.Phase.SETUP ),
			"expect": Status.FAIL,
		},
		{
			"name": "RunAssert",
			"case": AssertCase.new( CaseSession.Phase.RUN ),
			"expect": Status.FAIL,
		},
		{
			"name": "CleanupAssert",
			"case": AssertCase.new( CaseSession.Phase.CLEANUP ),
			"expect": Status.FAIL,
		},
		{
			"name": "PostAssert",
			"case": AssertCase.new( CaseSession.Phase.POST ),
			"expect": Status.FAIL,
			"hook_plant": true,
		},
	]
