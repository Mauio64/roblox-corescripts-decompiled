local Dash = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/Dash")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/React")
require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/SystemInfoProtocol")
require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/AppCommonLib")

local BugReporterModal = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/BugReporterModal")
local useBugReporterModalProps = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/useBugReporterModalProps")
require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/BugReporterTypes")

local defineFastInt = game:DefineFastInt("InAppBugReporterMinCommentLength", 15)

local function BugReporterModalContainer(p2)
	local v5 = useBugReporterModalProps(Dash.assign(p2, { minCommentLength = defineFastInt }))

	return React.createElement(BugReporterModal, v5)
end

return BugReporterModalContainer
