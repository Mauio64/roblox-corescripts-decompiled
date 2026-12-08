local parent = script:FindFirstAncestor("SplitPane").Parent

local AppSplitView = require(parent.AppSplitView)
require(parent.Navigation)

local isSupportPaneScreen = require(script.Parent.isSupportPaneScreen)
local stackScreenRules = require(script.Parent.stackScreenRules)
require(script.Parent.Parent.Hooks.useSplitLayoutStatus)

local SupportPaneMode = AppSplitView.Enums.SupportPaneMode

local function isOpaqueScreen(descriptor): boolean -- 1 equivalent call inferred from this helper
	local options = descriptor.options
	return options == nil or not (options.transparent or options.overlayEnabled)
end

local function getVisibleScreenIndices(list, data)
	local visibleScreenIndices = {}
	local v

	if data == nil then
		v = false
	else
		v = data.isSplitLayoutEnabled and data.isSplitEnabled
	end

	local isRouteActiveOnPane = v and data.isRouteActiveOnPane
	local v2 = not isRouteActiveOnPane and {} or data.paneIndices
	local supportPaneMode

	if v then
		supportPaneMode = data.supportPaneMode
	end

	if isRouteActiveOnPane and supportPaneMode ~= SupportPaneMode.Collapsed and #v2 > 0 then
		visibleScreenIndices[v2[#v2]] = true
	end

	local v3 = isRouteActiveOnPane and supportPaneMode == SupportPaneMode.Expanded
	local topEligibleIndex = stackScreenRules.getTopEligibleIndex(list)

	for i = #list, 1, -1 do
		local item = list[i]

		if table.find(v2, i) ~= nil or stackScreenRules.isScreenSkippedByStack(item, data) then
			continue
		end

		if v and stackScreenRules.isLiftableOverlayScreen(item) then
			if topEligibleIndex < i then
				visibleScreenIndices[i] = true
			end
		elseif v3 then
			if i <= topEligibleIndex or not v then
				break
			end
		else
			visibleScreenIndices[i] = true

			if isOpaqueScreen(item.descriptor) or v and isSupportPaneScreen(item) then -- inferred equivalent call
				v3 = true
			end
		end
	end

	return visibleScreenIndices
end

return getVisibleScreenIndices
