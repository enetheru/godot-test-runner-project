# Notes

Open work. A finished item leaves this file.

## 2026-11-12
- [ ] The additional play executables should be configurable rather than hard coded, so we can any variants
- [ ] hooks in general need to be expanded to be able to hook into more locations.
- [ ] if the test case has options, show them in the inspector when the case is clicked
## 2026-11-20
- [ ] The options tres file should probably be stored in the `user://` folder
- [ ] we could make the play runners run as headless by default unless a const is specified
## 2026-11-28
- [ ] when running in play mode, show an interface similar to that of the editor dock UI, styled similar to the benchmark suite.
- `{gdscript} TestTree`
	- [ ] instead of re-running a test case when the runner button for a test case is clicked again( ie it has already has a results card), scroll to the test card and highlight it
	- [ ] The Result list should highlight test cards that are selected (blue?)
	- [ ] The Result list should highlight test card that is active a separate colour (orange?)
	- [ ] we need the concept of a selection, and the active row so that we can scroll to the active 
- `{gdscript} ResultList`
	- [ ] Add buttons to toggle visibility of result card by `{gdscript} PASS`, `{gdscript} FAIL`, `{gdscript} WARNING`
	- [ ] Add a button to change sort order of `ResultsCards` from time forwards/reverse to tree-order
- `{gdscript} ResultsCard`
	- [ ] New concept `RunCard`, A `{gdscript} ResultsCard` holds multiple `RunCards`
	- [ ] Add new run results to the same test case `{gdscript} ResultsCard` as a `RunCard`
- `{gdscript} RunCard`
	- [ ] Add a time  duration for the run
	- [ ] inside each run result, show a  re-run button
	- [ ] The open trace button added by the `{gdscript} TracyCapture` hook can be moved to the `RunCard`
## 2026-11-29
- `{gdscript} TestTree`
	- [ ] The status does not show `{gdscript} CANCELLED` as a result, I think it probably doesn't show `{gdscript} TIMEOUT` either.
## 2026-11-30
- [ ] The play versions still don't report their data into the `{gdscript} RunCard`.
- [ ] The tests are hanging, they should timeout after a certain point and they don't.
- [ ] I could do with a cancel and continue to cancel a hung test, but continue processing the list.
- [ ] Perhaps the cancel buttons can be moved to the results list. got stuck on `{gdscript} hosts.gd` test and cancel doesn't work.
## 2026-12-01
- [ ] Clear results button should not clear an `{gdscript} INPROGRESS` status
- [ ] Cancellation still fails to cancel in some cases.
- `{gdscript} TestTree`
	- [ ] I could transform the constant values into Enums representing bitflags, and read a single constant
		- [ ] I could use a `{gdscript} static func` to return the test features
	- [ ] Is missing a lot of function comments.
- `{gdscript} CaseSession`
	- [ ] The `{gdscript} OK`/ `{gdscript} FAIL` values are swapped with what the engine defines, I really need to change that if I can.
		- [ ] It's worse than I thought, `{gdscript} _setup` and `{gdscript} _cleanup` use normal values, and the test run itself uses the reverse ones.
	- [ ] Rename `session.tree` to `session.scene_tree` so its super clear
- Testing cancellation and timeout
	- [ ] I can create empty cases that await indefinitely in each of the main control flow functions to prove the path.
- [ ] I get weirdness when clicking on scripts sometimes, I think I broke how the script opens in the editor.
- [ ] When I click on a single runner button to run a test, I see a function call to `_walk_rows` there are a few things in that function that I don't like.
- [ ] EditorMenu `{gdscript} var editor_runner:Callable` which I don't like because it's always being tested for validity, why cant it always be valid?
- [x] Filter box should be moved into the `{gdscript} TestTree` scene
## 2026-12-03
- [ ] if tracy isn't disconnected during the wait window, then we should continue anyway.
- [ ] I want to split the status into two lists, one for the run state: stopped, running, paused,  and one for the stopped state: pending, failed, succeeded, timed out, etc.
- [ ] I want to have hooks be able to interject at key points, not just at pre and post.