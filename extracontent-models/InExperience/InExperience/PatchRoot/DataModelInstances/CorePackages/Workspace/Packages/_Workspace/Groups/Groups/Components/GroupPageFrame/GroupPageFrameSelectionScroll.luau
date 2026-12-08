local parent = script:FindFirstAncestor("Groups").Parent

local AppBlox = require(parent.AppBlox)
local useAnimateScrollViewToSelection = AppBlox.useAnimateScrollViewToSelection
local React = require(parent.React)
local SduiCoreSystem = require(parent.SduiCoreSystem)
local SduiComponentType = SduiCoreSystem.SduiComponentType
local SduiSharedUtilities = require(parent.SduiSharedUtilities)

local UiStatus = SduiSharedUtilities.UiStatus
local useComponentConfig = SduiSharedUtilities.useComponentConfig
local useUiStatus = SduiSharedUtilities.useUiStatus

local function SelectionScroll(p): nil
	useAnimateScrollViewToSelection(p.scrollingFrameRef, 0.4)
	return nil
end

local function GroupPageFrameSelectionScroll(props)
	local v = useUiStatus(props.configKey)
	local v2 = useComponentConfig(props.configKey, props.identifier)
	local v3

	if v == UiStatus.Loading or v == UiStatus.Error or v2 == nil then
		v3 = false
	else
		v3 = v2.componentType == SduiComponentType.VerticalFeed
	end

	if v3 then
		return nil
	end

	return React.createElement(SelectionScroll, { scrollingFrameRef = props.scrollingFrameRef })
end

return GroupPageFrameSelectionScroll
