local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/React")

local floatingBanner = Foundation.FloatingBanner

local function SduiFloatingBanner(props)
	local v5 = {
		isOpen = props.isOpen == nil or props.isOpen,
		title = props.title,
		description = props.description,
		actions = props.primaryAction and {
			primary = { onActivated = props.primaryAction }
		} or nil,
		onClose = props.onClose,
		onCloseComplete = props.onCloseComplete,
		testId = props.testId
	}

	if props.thumbnailComponent then
		v5.thumbnail = { type = "Slot", children = props.thumbnailComponent }
	elseif props.thumbnailIcon then
		v5.thumbnail = { type = "Icon", icon = props.thumbnailIcon }
	elseif props.thumbnailImage then
		v5.thumbnail = { type = "Image", image = props.thumbnailImage }
	elseif props.thumbnailUserId then
		v5.thumbnail = {
			type = "Avatar",
			userId = props.thumbnailUserId,
			userPresence = props.thumbnailUserPresence
		}
	end

	return React.createElement(floatingBanner, v5)
end

return React.memo(SduiFloatingBanner)
