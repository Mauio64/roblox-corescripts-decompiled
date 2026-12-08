local AppSplitView = require("@game/CorePackages/Workspace/Packages/_Workspace/SplitPane/AppSplitView")
require("@game/CorePackages/Workspace/Packages/_Workspace/SplitPane/Navigation")

local isSupportPaneScreen = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Utils/isSupportPaneScreen")
local stackScreenRules = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Utils/stackScreenRules")
require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Hooks/useSplitLayoutStatus")

local supportPaneMode = AppSplitView.Enums.SupportPaneMode

local function isOpaqueScreen(p2): boolean
	local options = p2.options
	return options == nil or not (options.transparent or options.overlayEnabled)
end

local function getVisibleScreenIndices(list, data)
	local visibleScreenIndices = {}
	local v5 = not (data == nil) and (data.isSplitLayoutEnabled and data.isSplitEnabled)
	local isRouteActiveOnPane = v5 and data.isRouteActiveOnPane
	local v6 = not isRouteActiveOnPane and {} or data.paneIndices
	local supportPaneMode2 = if v5 then data.supportPaneMode else nil

	if isRouteActiveOnPane and supportPaneMode2 ~= supportPaneMode.Collapsed and #v6 > 0 then
		visibleScreenIndices[v6[#v6]] = true
	end

	local v7 = isRouteActiveOnPane and supportPaneMode2 == supportPaneMode.Expanded
	local topEligibleIndex = stackScreenRules.getTopEligibleIndex(list)

	for i = #list, 1, -1 do
		local item = list[i]

		if table.find(v6, i) ~= nil or stackScreenRules.isScreenSkippedByStack(item, data) then
			continue
		end

		if v5 and stackScreenRules.isLiftableOverlayScreen(item) then
			if topEligibleIndex < i then
				visibleScreenIndices[i] = true
			end
		elseif v7 then
			if i <= topEligibleIndex or not v5 then
				break
			end
		else
			visibleScreenIndices[i] = true
			local options = item.descriptor.options

			if
				options == nil
				or not (options.transparent or options.overlayEnabled)
				or v5 and isSupportPaneScreen(item)
			then
				v7 = true
			end
		end
	end

	return visibleScreenIndices
end

return getVisibleScreenIndices
