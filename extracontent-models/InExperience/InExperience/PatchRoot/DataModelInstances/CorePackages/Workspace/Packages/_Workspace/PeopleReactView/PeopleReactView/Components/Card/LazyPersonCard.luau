local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local parent = PeopleReactView.Parent

local React = require(parent.React)
local ReactIs = require(parent.ReactIs)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)

local Foundation = require(parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View

local PeopleService = require(parent.PeopleService)

require(PeopleReactView.Stores.GetScrollingFrameStore)

local PersonCard = require(PeopleReactView.Components.Card.PersonCard)
local LazyScrollingComponent = require(PeopleReactView.Components.Common.LazyScrollingComponent)
local getPersonCardHeight = require(PeopleReactView.Utils.getPersonCardHeight)

local getFFlagPeoplePageEnablePersonSignalStore = PeopleService.getService("Flags").GetFFlagPeoplePageEnablePersonSignalStore

local SharedFlags = require(parent.SharedFlags)
local FFlagDeferPeoplePageContentsBesideSideSheet = SharedFlags.FFlagDeferPeoplePageContentsBesideSideSheet

local memo = React.memo(function(p)
	return React.createElement(View, { tag = "bg-surface-100 radius-medium", Size = p.size })
end)

return React.memo(function(props)
	local v = useTokens()
	local placeholderLayoutOrder

	if getFFlagPeoplePageEnablePersonSignalStore() then
		placeholderLayoutOrder = SignalsReact.useSignalBinding(Signals.createComputed(function(p)
			if type(props.layoutOrder) == "function" then
				return props.layoutOrder(p)
			end

			return props.layoutOrder or 0
		end))
	end

	local size

	if ReactIs.isBinding(props.width) then
		size = props.width:map(function(p: number)
			if FFlagDeferPeoplePageContentsBesideSideSheet then
				return (UDim2.fromOffset(p, getPersonCardHeight(p, v)))
			end

			return (UDim2.new(0, p, 0, p + v.Size.Size_1400))
		end)
	elseif FFlagDeferPeoplePageContentsBesideSideSheet then
		size = UDim2.fromOffset(props.width, getPersonCardHeight(props.width, v))
	else
		size = UDim2.new(0, props.width, 0, props.width + v.Size.Size_1400)
	end

	local element = React.createElement(PersonCard, {
		width = props.width,
		person = props.person,
		showTooltip = props.showTooltip,
		onDismissTooltip = props.onDismissTooltip,
		shouldShowMenu = props.shouldShowMenu,
		layoutOrder = props.layoutOrder,
		isCompactCardLayout = props.isCompactCardLayout
	})

	local element2 = React.createElement(memo, { size = size })

	if not props.scrollingFrameStore then
		return element
	end

	local createElement = React.createElement
	local v2 = {
		scrollingFrameAbsolutePositionY = props.scrollingFrameStore.getAbsolutePositionY,
		scrollingFrameAbsoluteSizeY = props.scrollingFrameStore.getAbsoluteSizeY,
		scrollingFrameCanvasPositionY = props.scrollingFrameStore.getCanvasPositionY,
		placeholder = element2,
		placeholderLayoutOrder = 0
	}

	if not getFFlagPeoplePageEnablePersonSignalStore() then
		placeholderLayoutOrder = props.layoutOrder
	end

	v2.placeholderLayoutOrder = placeholderLayoutOrder
	return createElement(LazyScrollingComponent, v2, { PersonCard = element })
end)
