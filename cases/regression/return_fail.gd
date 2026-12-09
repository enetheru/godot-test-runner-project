@tool
extends TR_Strategy

## Each child returns fail during one phase.
## The host reports that phase as failed.


class Gate extends TR_Hook:
	var fail_when:int


	func _pre() -> Error:
		if fail_when == CaseSession.Phase.PRE:
			return FAILED

		return OK


	func _post() -> Error:
		if fail_when == CaseSession.Phase.POST:
			return FAILED

		return OK


class ReturnCase extends TR_Case:
	var fail_when:int


	func _init( phase:int ) -> void:
		fail_when = phase


	func _title() -> String:
		return ""


	func _description() -> String:
		return ""


	func _configure() -> void:
		if fail_when != CaseSession.Phase.PRE and fail_when != CaseSession.Phase.POST:
			return

		var gate := Gate.new()
		gate.fail_when = fail_when
		session.hooks.append( gate )


	func _setup() -> int:
		if fail_when == CaseSession.Phase.SETUP:
			return FAILED

		return OK


	func _run_test() -> int:
		if fail_when == CaseSession.Phase.PRE or fail_when == CaseSession.Phase.SETUP:
			session.check( false, "body ran" )
			return session.runcode

		if fail_when == CaseSession.Phase.RUN:
			session.check( true, "body" )
			return FAILED

		return OK


	func _cleanup() -> int:
		if fail_when == CaseSession.Phase.CLEANUP:
			return FAILED

		return OK


func _title() -> String:
	return "PhaseReturn"


func _description() -> String:
	return "Each child returns fail during one phase. " \
	+ "The host reports that phase as failed."


func _children() -> Array:
	return [
		{
			"name": "PreReturn",
			"case": ReturnCase.new( CaseSession.Phase.PRE ),
			"expect": Status.FAIL,
			"phase": CaseSession.Phase.PRE,
			"hook_plant": true,
		},
		{
			"name": "SetupReturn",
			"case": ReturnCase.new( CaseSession.Phase.SETUP ),
			"expect": Status.FAIL,
			"phase": CaseSession.Phase.SETUP,
		},
		{
			"name": "RunReturn",
			"case": ReturnCase.new( CaseSession.Phase.RUN ),
			"expect": Status.FAIL,
			"phase": CaseSession.Phase.RUN,
		},
		{
			"name": "CleanupReturn",
			"case": ReturnCase.new( CaseSession.Phase.CLEANUP ),
			"expect": Status.FAIL,
			"phase": CaseSession.Phase.CLEANUP,
		},
		{
			"name": "PostReturn",
			"case": ReturnCase.new( CaseSession.Phase.POST ),
			"expect": Status.FAIL,
			"phase": CaseSession.Phase.POST,
			"hook_plant": true,
		},
	]
