local parent = script:FindFirstAncestor("BugReporting").Parent
local Signals = require(parent.Signals)
local createInExpBugReportStore = require(script.createInExpBugReportStore)

return Signals.createComputed(createInExpBugReportStore)
