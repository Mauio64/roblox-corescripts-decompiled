local useAnimateScrollViewToSelection = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/AppBlox").useAnimateScrollViewToSelection
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")
local sduiComponentType = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SduiCoreSystem").SduiComponentType
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SduiSharedUtilities")

local uiStatus = SduiSharedUtilities.UiStatus
local useComponentConfig = SduiSharedUtilities.useComponentConfig
local useUiStatus = SduiSharedUtilities.useUiStatus

local function SelectionScroll(p2): nil
	useAnimateScrollViewToSelection(p2.scrollingFrameRef, 0.4)
	return nil
end

local function GroupPageFrameSelectionScroll(props)
	local v5 = useUiStatus(props.configKey)
	local v6 = useComponentConfig(props.configKey, props.identifier)
	local v7

	if v5 == uiStatus.Loading or v5 == uiStatus.Error or v6 == nil then
		v7 = false
	else
		v7 = v6.componentType == sduiComponentType.VerticalFeed
	end

	if v7 then
		return nil
	end

	return React.createElement(SelectionScroll, {
		scrollingFrameRef = props.scrollingFrameRef
	})
end

return GroupPageFrameSelectionScroll
