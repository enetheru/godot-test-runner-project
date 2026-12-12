@tool
extends TR_Case

##[codeblock lang=text]
##│  ___        _               _  _          _
##│ / __|  _ __| |_ ___ _ __   | || |___  ___| |__ ___
##│| (_| || (_-<  _/ _ \ '  \  | __ / _ \/ _ \ / /(_-<
##│ \___\_,_/__/\__\___/_|_|_| |_||_\___/\___/_\_\/__/
##╰─────────────────────────────────────────────────────
##[/codeblock]Configure names the run budget and installs hooks.
##
## Description.
##[br][br]
## More detail…
## Configure names the run budget and installs hooks.
##
## Pre runs before the body. Post appends an output line. The run phase
## is the value configure stores.

class Probe extends TR_Hook:
	# ██████  ██████   ██████  ██████  ███████ ██████  ████████ ██ ███████ ███████ #
	# ██   ██ ██   ██ ██    ██ ██   ██ ██      ██   ██    ██    ██ ██      ██      #
	# ██████  ██████  ██    ██ ██████  █████   ██████     ██    ██ █████   ███████ #
	# ██      ██   ██ ██    ██ ██      ██      ██   ██    ██    ██ ██           ██ #
	# ██      ██   ██  ██████  ██      ███████ ██   ██    ██    ██ ███████ ███████ #
	func                        ________PROPERTIES_______              ()->void:pass

	var saw_pre: bool = false
	var sink: CaseSession


	#      ██████  ██    ██ ███████ ██████  ██████  ██ ██████  ███████ ███████     #
	#     ██    ██ ██    ██ ██      ██   ██ ██   ██ ██ ██   ██ ██      ██          #
	#     ██    ██ ██    ██ █████   ██████  ██████  ██ ██   ██ █████   ███████     #
	#     ██    ██  ██  ██  ██      ██   ██ ██   ██ ██ ██   ██ ██           ██     #
	#      ██████    ████   ███████ ██   ██ ██   ██ ██ ██████  ███████ ███████     #
	func                        ________OVERRIDES________              ()->void:pass

	func _pre() -> Error:
		saw_pre = true
		return OK


	func _post() -> Error:
		sink._note( "post" )
		# Drop the session edge. The hooks array is the remaining reference.
		sink = null
		return OK


#      ██████  ██    ██ ███████ ██████  ██████  ██ ██████  ███████ ███████     #
#     ██    ██ ██    ██ ██      ██   ██ ██   ██ ██ ██   ██ ██      ██          #
#     ██    ██ ██    ██ █████   ██████  ██████  ██ ██   ██ █████   ███████     #
#     ██    ██  ██  ██  ██      ██   ██ ██   ██ ██ ██   ██ ██           ██     #
#      ██████    ████   ███████ ██   ██ ██   ██ ██ ██████  ███████ ███████     #
func                        ________OVERRIDES________              ()->void:pass

func _title() -> String:
		return ""


func _description() -> String:
	return "Configure names the run budget and installs hooks. Pre runs before the body. Post appends an output line. The run phase is the value configure stores."


func _configure() -> void:
	var run_budget:float = session.phase_budget[CaseSession.Phase.RUN]
	session.check( run_budget == 5.0, "default" )
	session.phase_budget[ CaseSession.Phase.RUN ] = 2.5
	var probe := Probe.new()
	probe.sink = session
	session.hooks.append( probe )


func _run_test() -> int:
	var run_budget:float = session.phase_budget[CaseSession.Phase.RUN]
	session.check( run_budget == 2.5, "budget" )
	var installed: Probe = null
	for hook: TR_Hook in session.hooks:
		if hook is Probe:
			installed = hook as Probe
	session.check( installed != null, "hooks" )
	if installed != null:
		session.check( installed.saw_pre, "pre" )
	return session.runcode
