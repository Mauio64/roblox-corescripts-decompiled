local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local parent = PeopleReactView.Parent

local React = require(parent.React)

local RobloxAppEnums = require(parent.RobloxAppEnums)
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useDeviceOrientation = RobloxAppHooks.useDeviceOrientation

local Foundation = require(parent.Foundation)
local View = Foundation.View

local FFlagPeopleListButtonOverflow = require(PeopleReactView.Flags.FFlagPeopleListButtonOverflow)

require(PeopleReactView.Stores.GetScrollingFrameStore)

local PersonRow = require(PeopleReactView.Components.List.PersonRow)
local PeoplePageLayoutContext = require(PeopleReactView.PeoplePageLayoutContext)
local LazyScrollingComponent = require(PeopleReactView.Components.Common.LazyScrollingComponent)
local getPersonRowPlaceholderTag = require(PeopleReactView.Utils.getPersonRowPlaceholderTag)

local SharedFlags = require(parent.SharedFlags)
local FFlagDeferPeoplePageContentsBesideSideSheet = SharedFlags.FFlagDeferPeoplePageContentsBesideSideSheet

local memo = React.memo(function(p)
	local createElement = React.createElement
	local tag

	if FFlagDeferPeoplePageContentsBesideSideSheet then
		tag = getPersonRowPlaceholderTag(p.isPortrait)
	else
		tag = {
			["bg-surface-200 radius-medium"] = true,
			["size-full-2600"] = p.isPortrait,
			["size-full-1500"] = not p.isPortrait
		}
	end

	return createElement(View, { tag = tag })
end)

return React.memo(function(props)
	local v = useDeviceOrientation() == RobloxAppEnums.DeviceOrientationMode.Portrait
	local v2 = React.useContext(PeoplePageLayoutContext)
	local isPortrait = v or FFlagPeopleListButtonOverflow and v2.isCompact

	local element = React.createElement(PersonRow, {
		person = props.person,
		layoutOrder = props.layoutOrder
	})

	local element2 = React.createElement(memo, { isPortrait = isPortrait })

	if props.scrollingFrameStore then
		return React.createElement(LazyScrollingComponent, {
			scrollingFrameAbsolutePositionY = props.scrollingFrameStore.getAbsolutePositionY,
			scrollingFrameAbsoluteSizeY = props.scrollingFrameStore.getAbsoluteSizeY,
			scrollingFrameCanvasPositionY = props.scrollingFrameStore.getCanvasPositionY,
			placeholder = element2,
			placeholderLayoutOrder = props.layoutOrder
		}, { PersonRow = element })
	end

	return element
end)
