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
- [ ] when running in play mode, show an interface similar to that of the editor dock ui, styled similar to the benchmark suite.
- TestTree
	- [ ] instead of re-running a test case when the runner button for a test case is clicked again( ie it has already has a results card), scroll to the test card and highlight it
	- [ ] The Result list should highlight test cards that are selected (blue?)
	- [ ] The Result list should highlight test card that is active a separate colour (orange?)
	- [ ] we need the concept of a selection, and the active row so that we can scroll to the active 
- ResultList
	- [ ] When adding a result to the results list, automatically scroll to it
	- [ ] Add buttons to toggle visibility of result card by PASS,FAIL,WARNING
	- [ ] Add a button to change sort order of ResultsCards from time forwards/reverse to tree-order
- ResultsCard
	- [x] The ResultCard title dissapears after it is expanded to a certain width, depends on the inner text
	- [ ] New concept RunCard, A ResultsCard holds multiple RunCards
	- [ ] Add new run results to the same test case ResultsCard as a RunCard
	- [ ] text areas in ResultsCard and RunCard should not be scrollable, or clipped
- RunCard
	- [ ] Add a timeduration for the run
	- [ ] inside each run result, show a  re-run button
	- [ ] The open trace button added by the TracyCapture hook can be moved to the RunCard