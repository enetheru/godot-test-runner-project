@tool
extends TR_Strategy

##[codeblock lang=text]
##│  ___                  _
##│ / __|__ _ _ _  __ ___| |
##│| (__/ _` | ' \/ _/ -_) |
##│ \___\__,_|_||_\__\___|_|
##╰───────────────────────────
##[/codeblock]Each child cancels during one phase and waits there.
## The host reports that phase as cancelled.


class Gate extends TR_Hook:
	# ██████  ██████   ██████  ██████  ███████ ██████  ████████ ██ ███████ ███████ #
	# ██   ██ ██   ██ ██    ██ ██   ██ ██      ██   ██    ██    ██ ██      ██      #
	# ██████  ██████  ██    ██ ██████  █████   ██████     ██    ██ █████   ███████ #
	# ██      ██   ██ ██    ██ ██      ██      ██   ██    ██    ██ ██           ██ #
	# ██      ██   ██  ██████  ██      ███████ ██   ██    ██    ██ ███████ ███████ #
	func                        ________PROPERTIES_______              ()->void:pass

	var cancel_when:int

	#            ███████ ██  ██████  ███    ██  █████  ██      ███████             #
	#            ██      ██ ██       ████   ██ ██   ██ ██      ██                  #
	#            ███████ ██ ██   ███ ██ ██  ██ ███████ ██      ███████             #
	#                 ██ ██ ██    ██ ██  ██ ██ ██   ██ ██           ██             #
	#            ███████ ██  ██████  ██   ████ ██   ██ ███████ ███████             #
	func                        _________SIGNALS_________              ()->void:pass

	signal never_emitted


	#      ██████  ██    ██ ███████ ██████  ██████  ██ ██████  ███████ ███████     #
	#     ██    ██ ██    ██ ██      ██   ██ ██   ██ ██ ██   ██ ██      ██          #
	#     ██    ██ ██    ██ █████   ██████  ██████  ██ ██   ██ █████   ███████     #
	#     ██    ██  ██  ██  ██      ██   ██ ██   ██ ██ ██   ██ ██           ██     #
	#      ██████    ████   ███████ ██   ██ ██   ██ ██ ██████  ███████ ███████     #
	func                        ________OVERRIDES________              ()->void:pass

	func _pre() -> Error:
		if cancel_when == CaseSession.Phase.PRE:
			session.cancel()
			await never_emitted
		return OK


	func _post() -> Error:
		if cancel_when == CaseSession.Phase.POST:
			session.cancel()
			await never_emitted
		return OK


class CancelCase extends TR_Case:
	# ██████  ██████   ██████  ██████  ███████ ██████  ████████ ██ ███████ ███████ #
	# ██   ██ ██   ██ ██    ██ ██   ██ ██      ██   ██    ██    ██ ██      ██      #
	# ██████  ██████  ██    ██ ██████  █████   ██████     ██    ██ █████   ███████ #
	# ██      ██   ██ ██    ██ ██      ██      ██   ██    ██    ██ ██           ██ #
	# ██      ██   ██  ██████  ██      ███████ ██   ██    ██    ██ ███████ ███████ #
	func                        ________PROPERTIES_______              ()->void:pass

	var cancel_when:int

	#            ███████ ██  ██████  ███    ██  █████  ██      ███████             #
	#            ██      ██ ██       ████   ██ ██   ██ ██      ██                  #
	#            ███████ ██ ██   ███ ██ ██  ██ ███████ ██      ███████             #
	#                 ██ ██ ██    ██ ██  ██ ██ ██   ██ ██           ██             #
	#            ███████ ██  ██████  ██   ████ ██   ██ ███████ ███████             #
	func                        _________SIGNALS_________              ()->void:pass

	signal never_emitted


	#      ██████  ██    ██ ███████ ██████  ██████  ██ ██████  ███████ ███████     #
	#     ██    ██ ██    ██ ██      ██   ██ ██   ██ ██ ██   ██ ██      ██          #
	#     ██    ██ ██    ██ █████   ██████  ██████  ██ ██   ██ █████   ███████     #
	#     ██    ██  ██  ██  ██      ██   ██ ██   ██ ██ ██   ██ ██           ██     #
	#      ██████    ████   ███████ ██   ██ ██   ██ ██ ██████  ███████ ███████     #
	func                        ________OVERRIDES________              ()->void:pass

	func _init( phase:int ) -> void:
		cancel_when = phase


	func _title() -> String:
		return ""


	func _description() -> String:
		return ""


	func _configure() -> void:
		if cancel_when != CaseSession.Phase.PRE and cancel_when != CaseSession.Phase.POST:
			return
		var gate := Gate.new()
		gate.cancel_when = cancel_when
		session.hooks.append(gate)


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


#      ██████  ██    ██ ███████ ██████  ██████  ██ ██████  ███████ ███████     #
#     ██    ██ ██    ██ ██      ██   ██ ██   ██ ██ ██   ██ ██      ██          #
#     ██    ██ ██    ██ █████   ██████  ██████  ██ ██   ██ █████   ███████     #
#     ██    ██  ██  ██  ██      ██   ██ ██   ██ ██ ██   ██ ██           ██     #
#      ██████    ████   ███████ ██   ██ ██   ██ ██ ██████  ███████ ███████     #
func                        ________OVERRIDES________              ()->void:pass

func _title() -> String:
	return "PhaseCancel"


func _description() -> String:
	return "Each child cancels during one phase and waits there." \
	+ "The host reports that phase as cancelled."


func _children() -> Array:
	return [
		{
			"name": "PreCancel",
			"case": CancelCase.new(CaseSession.Phase.PRE),
			"expect": Status.CANCELLED,
			"phase": CaseSession.Phase.PRE,
			"hook_plant": true,
		},
		{
			"name": "SetupCancel",
			"case": CancelCase.new(CaseSession.Phase.SETUP),
			"expect": Status.CANCELLED,
			"phase": CaseSession.Phase.SETUP,
		},
		{
			"name": "RunCancel",
			"case": CancelCase.new(CaseSession.Phase.RUN),
			"expect": Status.CANCELLED,
			"phase": CaseSession.Phase.RUN,
		},
		{
			"name": "CleanupCancel",
			"case": CancelCase.new(CaseSession.Phase.CLEANUP),
			"expect": Status.CANCELLED,
			"phase": CaseSession.Phase.CLEANUP,
		},
		{
			"name": "PostCancel",
			"case": CancelCase.new(CaseSession.Phase.POST),
			"expect": Status.CANCELLED,
			"phase": CaseSession.Phase.POST,
			"hook_plant": true,
		},
	]
