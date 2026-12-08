@tool
extends TR_Case

## Configure can replace the budget. A planted fault reports its own status,
## and the body of a failed setup or pre does not run.

const Drive = preload( "drive.gd" )


@abstract
class Plant extends TR_Case:
	var body_ran: bool = false

	func _title() -> String:
		return ""

	func _description() -> String:
		return ""


class SetupFault extends Plant:
	func _setup() -> Error:
		return FAILED

	func _run_test() -> int:
		body_ran = true
		return OK


class CleanupFault extends Plant:
	func _run_test() -> int:
		return OK

	func _cleanup() -> Error:
		return FAILED


class PreGate extends TR_Hook:
	func _pre() -> Error:
		return FAILED

	func _post() -> Error:
		return OK


class PreFault extends Plant:
	func _configure() -> void:
		session.hooks.append( PreGate.new() )

	func _run_test() -> int:
		body_ran = true
		return OK


class PostGate extends TR_Hook:
	func _pre() -> Error:
		return OK

	func _post() -> Error:
		return FAILED


class PostFault extends Plant:
	func _configure() -> void:
		session.hooks.append( PostGate.new() )

	func _run_test() -> int:
		return OK


class ReturnFault extends Plant:
	func _run_test() -> int:
		session.check( true, "body" )
		return FAILED


class CheckFault extends Plant:
	func _run_test() -> int:
		session.check( 1 == 2, "one equals two" )
		return OK



static func _static_init() -> void:
	config.budget_s = 3.0


func _title() -> String:
		return ""


func _description() -> String:
	return "Configure can replace the budget. A planted fault reports its own status, and the body of a failed setup or pre does not run."


func _configure() -> void:
	session.check( session.budget_s == 3.0, "budget from the constant" )
	session.budget_s = 4.0


func _run_test() -> int:
	session.check( session.budget_s == 4.0, "budget replaced" )
	await _watch( SetupFault.new(), Status.FAIL, CaseSession.Phase.SETUP, true )
	await _watch( CleanupFault.new(), Status.FAIL, CaseSession.Phase.CLEANUP, false )
	await _watch( PreFault.new(), Status.FAIL, CaseSession.Phase.PRE, true )
	await _watch( PostFault.new(), Status.FAIL, CaseSession.Phase.POST, false )
	await _watch( ReturnFault.new(), Status.FAIL, CaseSession.Phase.RUN, false )
	await _watch( CheckFault.new(), Status.FAIL, CaseSession.Phase.RUN, false )
	return session.runcode


func _watch( plant:Plant, expect:Status, expect_phase:CaseSession.Phase, skip_body:bool ) -> void:
	var got:int = await Drive.run( session, plant )
	session.check( got == expect, str( Status.find_key( expect ) ) )
	session.check( plant.session.status_phase == expect_phase, str( CaseSession.Phase.find_key( expect_phase ) ) )
	if skip_body:
		session.check( not plant.body_ran, str( Status.find_key( expect ) ) + " skipped the body" )
