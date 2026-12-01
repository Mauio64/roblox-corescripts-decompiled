local parent = script:FindFirstAncestor("SduiFoundation").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local FloatingBanner = Foundation.FloatingBanner

local function SduiFloatingBanner(props)
	local v = {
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
		v.thumbnail = { type = "Slot", children = props.thumbnailComponent }
	elseif props.thumbnailIcon then
		v.thumbnail = { type = "Icon", icon = props.thumbnailIcon }
	elseif props.thumbnailImage then
		v.thumbnail = { type = "Image", image = props.thumbnailImage }
	elseif props.thumbnailUserId then
		v.thumbnail = {
			type = "Avatar",
			userId = props.thumbnailUserId,
			userPresence = props.thumbnailUserPresence
		}
	end

	return React.createElement(FloatingBanner, v)
end

return React.memo(SduiFloatingBanner)
