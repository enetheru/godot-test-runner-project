@tool
extends TR_Strategy

## Tests whether a test times out in each of the phases when the test
## awaits for a signal that will never be emitted.


class Gate extends TR_Hook:
	var timeout_when:int

	signal never_emitted


	func _pre() -> Error:
		if timeout_when == CaseSession.Phase.PRE:
			await never_emitted
			return OK
		return OK


	func _post() -> Error:
		if timeout_when == CaseSession.Phase.POST:
			await never_emitted
			return OK
		return OK


class TimeoutCase extends TR_Case:
	var timeout_when:int

	signal never_emitted


	func _init( phase:int ) -> void:
		timeout_when = phase


	func _title() -> String:
		return ""


	func _description() -> String:
		return ""


	func _configure() -> void:
		if timeout_when != CaseSession.Phase.PRE and timeout_when != CaseSession.Phase.POST:
			return
		var gate := Gate.new()
		gate.timeout_when = timeout_when
		session.hooks.append(gate)


	func _setup() -> int:
		if timeout_when == CaseSession.Phase.SETUP:
			await never_emitted
		return OK


	func _run_test() -> int:
		if timeout_when == CaseSession.Phase.RUN:
			await never_emitted
			return OK
		return OK


	func _cleanup() -> int:
		if timeout_when == CaseSession.Phase.CLEANUP:
			await never_emitted
			return OK
		return OK


func _title() -> String:
	return "PhaseTimeout"


func _description() -> String:
	return "Tests whether a test times out in each of the phases when the test" \
	+ "awaits for a signal that will never be emitted."


func _children() -> Array:
	return [
		{
			"name": "PreTimeout",
			"case": TimeoutCase.new(CaseSession.Phase.PRE),
			"expect": "pass",
			"hook_plant": true,
		},
		{
			"name": "SetupTimeout",
			"case": TimeoutCase.new(CaseSession.Phase.SETUP),
			"expect": "pass",
		},
		{
			"name": "RunTimeout",
			"case": TimeoutCase.new(CaseSession.Phase.RUN),
			"expect": "pass",
		},
		{
			"name": "CleanupTimeout",
			"case": TimeoutCase.new(CaseSession.Phase.CLEANUP),
			"expect": "pass",
		},
		{
			"name": "PostTimeout",
			"case": TimeoutCase.new(CaseSession.Phase.POST),
			"expect": "pass",
			"hook_plant": true,
		},
	]
