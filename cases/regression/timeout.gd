@tool
extends TR_Strategy

## The schedule accepts a planted failure, ignores a skip, and keeps a case file's status.


class SetupTimeout extends TR_Case:
	#signal never_emitted

	func _title() -> String:
		return ""

	func _description() -> String:
		return ""

	func _setup() -> int:
		#await never_emitted
		return OK

	func _run_test() -> int:
		return session.TEST_OK


class RunTimeout extends TR_Case:
	#signal never_emitted

	func _title() -> String:
		return ""

	func _description() -> String:
		return ""

	func _run_test() -> int:
		#await never_emitted
		return session.TEST_OK



class CleanupTimeout extends TR_Case:
	#signal never_emitted

	func _title() -> String:
		return ""

	func _description() -> String:
		return ""

	func _run_test() -> int:
		return session.TEST_OK

	func _cleanup() -> int:
		#await never_emitted
		return OK



func _title() -> String:
	return "PhaseTimeout"


func _description() -> String:
	return "Tests whether a test times out in each of the phases when the test" \
	+ "awaits for a signal that will never be emitted."


func _children() -> Array:
	return [
		{
			"name": "SetupTimeout",
			"case": SetupTimeout.new(),
			"expect": "pass",
		},
		{
			"name": "RunTimeout",
			"case": RunTimeout.new(),
			"expect": "pass",
		},
		{
			"name": "CleanupTimeout",
			"case": CleanupTimeout.new(),
			"expect": "pass",
		},
	]
