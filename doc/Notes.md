# Notes

Open work. A finished item leaves this file.

## 2026-11-12
- [ ] The additional play executables should be configurable rather than hard coded, so we can any variants
- [ ] hooks in general need to be expanded to be able to hook into more locations.
- [ ] if the test case has options, show them in the inspector when the case is clicked
## 2026-11-28
- [ ] when running in play mode, show an interface similar to that of the editor dock UI, styled similar to the benchmark suite.
## 2026-11-30
- [ ] The play versions still don't report their data into the `{gdscript} RunCard`.
- [ ] The tests are hanging, they should timeout after a certain point and they don't.
- [ ] I could do with a cancel and continue to cancel a hung test, but continue processing the list.
- [ ] Perhaps the cancel buttons can be moved to the results list. got stuck on `{gdscript} hosts.gd` test and cancel doesn't work.
## 2026-12-01
- [ ] Cancellation still fails to cancel in some cases.
## 2026-12-03
- [ ] if tracy isn't disconnected during the wait window, then we should continue anyway.
- [ ] I want to split the status into two lists, one for the run state: stopped, running, paused,  and one for the stopped state: pending, failed, succeeded, timed out, etc.
- [ ] I want to have hooks be able to interject at key points, not just at pre and post.
## 2026-12-09
- [ ] I don't understand why `service.gd` has `_BATCH_UID` to load `batch.gd`
- [ ] `CaseSession.Status` needs to be re-ordered
- [x] strategy `expecting` is a string which seems under specified.
- [ ] strategy is also not well represented in the run report