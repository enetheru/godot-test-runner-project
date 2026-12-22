@tool
extends TR_Strategy

##[codeblock lang=text]
##│ _____ _                    _
##│|_   _(_)_ __  ___ ___ _  _| |_
##│  | | | | '  \/ -_) _ \ || |  _|
##│  |_| |_|_|_|_\___\___/\_,_|\__|
##╰──────────────────────────────────
##[/codeblock]Tests whether a test times out in each of the phases when the test
##
## Description.
##[br][br]
## More detail…
## Tests whether a test times out in each of the phases when the test
## awaits for a signal that will never be emitted.


class Gate extends TR_Hook:
	# ██████  ██████   ██████  ██████  ███████ ██████  ████████ ██ ███████ ███████ #
	# ██   ██ ██   ██ ██    ██ ██   ██ ██      ██   ██    ██    ██ ██      ██      #
	# ██████  ██████  ██    ██ ██████  █████   ██████     ██    ██ █████   ███████ #
	# ██      ██   ██ ██    ██ ██      ██      ██   ██    ██    ██ ██           ██ #
	# ██      ██   ██  ██████  ██      ███████ ██   ██    ██    ██ ███████ ███████ #
	func                        ________PROPERTIES_______              ()->void:pass

	var timeout_when:int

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
	# ██████  ██████   ██████  ██████  ███████ ██████  ████████ ██ ███████ ███████ #
	# ██   ██ ██   ██ ██    ██ ██   ██ ██      ██   ██    ██    ██ ██      ██      #
	# ██████  ██████  ██    ██ ██████  █████   ██████     ██    ██ █████   ███████ #
	# ██      ██   ██ ██    ██ ██      ██      ██   ██    ██    ██ ██           ██ #
	# ██      ██   ██  ██████  ██      ███████ ██   ██    ██    ██ ███████ ███████ #
	func                        ________PROPERTIES_______              ()->void:pass

	var timeout_when:int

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
		timeout_when = phase


	func _title() -> String:
		return ""


	func _description() -> String:
		return ""


	func _configure() -> void:
		session.phase_budget[ CaseSession.Phase.PRE ] = 0.25
		session.phase_budget[ CaseSession.Phase.SETUP ] = 0.25
		session.phase_budget[ CaseSession.Phase.RUN ] = 0.25
		session.phase_budget[ CaseSession.Phase.CLEANUP ] = 0.25
		session.phase_budget[ CaseSession.Phase.POST ] = 0.25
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


#      ██████  ██    ██ ███████ ██████  ██████  ██ ██████  ███████ ███████     #
#     ██    ██ ██    ██ ██      ██   ██ ██   ██ ██ ██   ██ ██      ██          #
#     ██    ██ ██    ██ █████   ██████  ██████  ██ ██   ██ █████   ███████     #
#     ██    ██  ██  ██  ██      ██   ██ ██   ██ ██ ██   ██ ██           ██     #
#      ██████    ████   ███████ ██   ██ ██   ██ ██ ██████  ███████ ███████     #
func                        ________OVERRIDES________              ()->void:pass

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
			"expect": Status.TIMEOUT,
			"phase": CaseSession.Phase.PRE,
			"hook_plant": true,
		},
		{
			"name": "SetupTimeout",
			"case": TimeoutCase.new(CaseSession.Phase.SETUP),
			"expect": Status.TIMEOUT,
			"phase": CaseSession.Phase.SETUP,
		},
		{
			"name": "RunTimeout",
			"case": TimeoutCase.new(CaseSession.Phase.RUN),
			"expect": Status.TIMEOUT,
			"phase": CaseSession.Phase.RUN,
		},
		{
			"name": "CleanupTimeout",
			"case": TimeoutCase.new(CaseSession.Phase.CLEANUP),
			"expect": Status.TIMEOUT,
			"phase": CaseSession.Phase.CLEANUP,
		},
		{
			"name": "PostTimeout",
			"case": TimeoutCase.new(CaseSession.Phase.POST),
			"expect": Status.TIMEOUT,
			"phase": CaseSession.Phase.POST,
			"hook_plant": true,
		},
	]
