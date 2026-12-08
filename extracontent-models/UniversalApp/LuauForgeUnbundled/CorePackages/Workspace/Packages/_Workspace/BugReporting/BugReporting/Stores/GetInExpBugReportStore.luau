local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/Signals")
local createInExpBugReportStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/Stores/GetInExpBugReportStore/createInExpBugReportStore")

return Signals.createComputed(createInExpBugReportStore)
