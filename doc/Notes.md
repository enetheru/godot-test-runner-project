# Notes
Open work. A finished item leaves this file.
## Old
- [ ] threaded file loading
## 2026-11-12
- [ ] The additional play executables should be configurable rather than hard coded, so we can launch any variants
- [ ] If the test case has options, show them in the inspector
## 2026-12-11
- `{gdscript} Hooks`
	- [ ] Divorce hooks from being tied to pre and post specifically
## 2026-12-12
- [ ] parallel feature could be useful
- [ ] we could load previous results
	- this was wanted today after I reloaded the editor directly after a long test run.
- [ ] test_tree filter could get multi-expression with column:filter like syntax
## 2026-12-13
- [ ] The layer restructure is becoming more desirable
	- [ ] Process
	- [ ] Session
	- [ ] Strategy
	- [ ] Case
- [ ] The results panel can be a reflection of the output folder, removing a result could delete the files
- [ ] The inspector could list all prior results in collapsible sections so they can be shown
- [ ] When running in batch mode, the individual tests are updated, but the test_tree remains in bulk pending, where it could update.
- [ ] case/strategy inspector should use bbcode for description and make the title more prominent
- [ ] manual export buttons for debug and release play modes
- [ ] configuring a play mode run flags in the options
- [ ] the tracy files and the log files should match their format, and the test_ prefix can be removed
## 2026-12-22
- [ ] The output filenames should be configurable.
- [ ] The dock host should be configurable to be either main screen, or dock. might be redundant in 4.8
- [ ] hooks should have a subsection in the settings.
- [x] some settings should show up without advanced turned on.
- [ ] design of tree/results/inspector is a little incoherant, duplicate information, unpredictable reactions to button presses, incomplete information.
- [ ] the order of the tr-opts inspector is all over the place.