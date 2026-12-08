require("@game/CorePackages/Workspace/Packages/_Workspace/SplitPane/Navigation")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/SplitPane/SharedFlags")

local isSupportPaneScreen = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Utils/isSupportPaneScreen")
require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Hooks/useSplitLayoutStatus")

local fFlagEnableSplitPaneStackFallbackFix = SharedFlags.FFlagEnableSplitPaneStackFallbackFix
local fFlagSplitPaneIneligibleStackFallback = SharedFlags.FFlagSplitPaneIneligibleStackFallback

return {
	isLiftableOverlayScreen = function(p2): boolean
		local options = p2.descriptor.options

		if options == nil or not options.transparent or options.overlayEnabled then
			return false
		end

		return options.splitPaneEligibility == nil
	end,
	getTopEligibleIndex = function(list)
		for i = #list, 1, -1 do
			local options = list[i].descriptor.options

			if options ~= nil and options.splitPaneEligibility ~= nil then
				return i
			end
		end

		return 0
	end,
	isScreenSkippedByStack = function(p2, data)
		if
			data == nil
			or data.isSplitLayoutEnabled
			or not isSupportPaneScreen(p2)
			or fFlagEnableSplitPaneStackFallbackFix and not data.wasSplitPaneAvailable
		then
			return false
		end

		return (not fFlagSplitPaneIneligibleStackFallback or data.isSplitEnabled) and true or false
	end
}
