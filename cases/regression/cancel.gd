@tool
extends TR_Strategy

## Each child cancels during one phase and waits there.
## The host reports that phase as cancelled.

class CancelCase extends TR_Case:
	var cancel_when:int

	signal never_emitted


	func _init( phase:int ) -> void:
		cancel_when = phase


	func _title() -> String:
		return ""


	func _description() -> String:
		return ""


	func _setup() -> int:
		if cancel_when == CaseSession.Phase.SETUP:
			session.cancel()
			await never_emitted
		return OK


	func _run_test() -> int:
		if cancel_when == CaseSession.Phase.RUN:
			session.cancel()
			await never_emitted
		return OK


	func _cleanup() -> int:
		if cancel_when == CaseSession.Phase.CLEANUP:
			session.cancel()
			await never_emitted
		return OK


func _title() -> String:
	return "PhaseCancel"


func _description() -> String:
	return "Each child cancels during one phase and waits there." \
	+ "The host reports that phase as cancelled."


func _children() -> Array:
	return [
		{
			"name": "SetupCancel",
			"case": CancelCase.new(CaseSession.Phase.SETUP),
			"expect": "setup cancelled",
		},
		{
			"name": "RunCancel",
			"case": CancelCase.new(CaseSession.Phase.RUN),
			"expect": "run cancelled",
		},
		{
			"name": "CleanupCancel",
			"case": CancelCase.new(CaseSession.Phase.CLEANUP),
			"expect": "cleanup cancelled",
		},
	]
