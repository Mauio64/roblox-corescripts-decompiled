local parent = script:FindFirstAncestor("SplitPane").Parent

require(parent.Navigation)
local SharedFlags = require(parent.SharedFlags)

local isSupportPaneScreen = require(script.Parent.isSupportPaneScreen)
require(script.Parent.Parent.Hooks.useSplitLayoutStatus)

local FFlagEnableSplitPaneStackFallbackFix = SharedFlags.FFlagEnableSplitPaneStackFallbackFix
local FFlagSplitPaneIneligibleStackFallback = SharedFlags.FFlagSplitPaneIneligibleStackFallback
local StackScreenRules = {}

function StackScreenRules.isLiftableOverlayScreen(p): boolean
	local options = p.descriptor.options

	if options == nil or not options.transparent or options.overlayEnabled then
		return false
	end

	return options.splitPaneEligibility == nil
end

function StackScreenRules.getTopEligibleIndex(list)
	for i = #list, 1, -1 do
		local options = list[i].descriptor.options

		if options ~= nil and options.splitPaneEligibility ~= nil then
			return i
		end
	end

	return 0
end

function StackScreenRules.isScreenSkippedByStack(p, data)
	if
		data == nil
		or data.isSplitLayoutEnabled
		or not isSupportPaneScreen(p)
		or FFlagEnableSplitPaneStackFallbackFix and not data.wasSplitPaneAvailable
	then
		return false
	end

	return (not FFlagSplitPaneIneligibleStackFallback or data.isSplitEnabled) and true or false
end

return StackScreenRules
