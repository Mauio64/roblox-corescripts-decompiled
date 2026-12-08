local parent = script:FindFirstAncestor("BugReporting").Parent

local Dash = require(parent.Dash)
local React = require(parent.React)
require(parent.SystemInfoProtocol)
require(parent.AppCommonLib)

local BugReporterModal = require(script.Parent.BugReporterModal)
local useBugReporterModalProps = require(script.Parent.useBugReporterModalProps)
require(script.Parent.BugReporterTypes)

local defineFastInt = game:DefineFastInt("InAppBugReporterMinCommentLength", 15)

local function BugReporterModalContainer(p)
	local v = useBugReporterModalProps(Dash.assign(p, { minCommentLength = defineFastInt }))

	return React.createElement(BugReporterModal, v)
end

return BugReporterModalContainer
