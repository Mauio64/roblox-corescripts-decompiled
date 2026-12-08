local Players = game:GetService("Players")

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local parent = PeopleReactView.Parent

local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)

local Foundation = require(parent.Foundation)
local useScaledValue = Foundation.Hooks.useScaledValue
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View

local Responsive = require(parent.Responsive)
local usePreferredInput = Responsive.usePreferredInput
local Input = Responsive.Input

local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local useLastInputMode = FocusNavigationUtils.useLastInputMode

local PeopleService = require(parent.PeopleService)

require(PeopleReactView.Stores.GetScrollingFrameStore)

local useCardWidth = require(PeopleReactView.Hooks.useCardWidth)
local useCardLayoutValues = require(PeopleReactView.Hooks.useCardLayoutValues)
local useGetPeopleService = require(PeopleReactView.Hooks.useGetPeopleService)
local resolveMinimumCardWidth = require(PeopleReactView.Utils.resolveMinimumCardWidth)

local PersonCard = require(PeopleReactView.Components.Card.PersonCard)
local LazyPersonCard = require(PeopleReactView.Components.Card.LazyPersonCard)
local VirtualizedGrid = require(PeopleReactView.Components.Common.VirtualizedGrid)

local Constants = require(PeopleReactView.Constants)

local LocalPlayer = Players.LocalPlayer

local SharedFlags = require(parent.SharedFlags)
local FFlagSideSheetOpenPeoplePage = SharedFlags.FFlagSideSheetOpenPeoplePage
local FFlagDeferPeoplePageContentsBesideSideSheet = SharedFlags.FFlagDeferPeoplePageContentsBesideSideSheet

local service = PeopleService.getService("Flags")
local getFFlagPeoplePageEnablePersonSignalStore = service.GetFFlagPeoplePageEnablePersonSignalStore
local getFFlagPeoplePageLazyRenderCards = service.GetFFlagPeoplePageLazyRenderCards
local defineFastInt = game:DefineFastInt("MaxNumUniversesExposedToCardTooltip", 3)

local v = false

local function PeopleCards(props)
	local v2 = useTokens()
	local medium = v2.Gap.Medium

	local v3 = useScaledValue(Constants.PEOPLEPAGE.PEOPLE_CARDS.MINIMUM_CARD_WIDTH)
	local v4

	if FFlagDeferPeoplePageContentsBesideSideSheet and FFlagSideSheetOpenPeoplePage then
		v4 = resolveMinimumCardWidth(props.minimumCardWidth, v3, v2.Config.UI.Scale)
	elseif FFlagSideSheetOpenPeoplePage and props.minimumCardWidth then
		v4 = props.minimumCardWidth * v2.Config.UI.Scale
	else
		v4 = v3
	end

	local state = nil
	local v5 = nil
	local v6

	if FFlagSideSheetOpenPeoplePage then
		local setState
		state, setState = React.useState(false)
		v5 = setState

		v6 = React.useCallback(function(p: number)
			v5(p < v3)
		end, { v3 })
	else
		v6 = nil
	end

	local v7 = nil
	local itemHeight = nil
	local numColumns = nil
	local v8 = nil
	local v9

	if getFFlagPeoplePageEnablePersonSignalStore() then
		v9, v7 = useCardWidth()
	else
		v9, itemHeight, numColumns, v8 = useCardLayoutValues()
	end

	local state2, setState

	if getFFlagPeoplePageEnablePersonSignalStore() then
		state2 = nil
		setState = nil
	else
		state2, setState = React.useState(false)
	end

	local v10 = useGetPeopleService("PeopleListStore")
	local v11

	if getFFlagPeoplePageEnablePersonSignalStore() then
		v11 = nil
	else
		v11 = SignalsReact.useSignalState(v10.people)
	end

	if getFFlagPeoplePageEnablePersonSignalStore() then
		SignalsReact.useSignalState(v10.peopleSignalMap.getCount)
	end

	local v12

	if getFFlagPeoplePageLazyRenderCards() then
		v12 = useLastInputMode()
	else
		v12 = nil
	end

	local v13

	if getFFlagPeoplePageLazyRenderCards() then
		v13 = usePreferredInput()
	else
		v13 = nil
	end

	local shouldShowMenu

	if getFFlagPeoplePageLazyRenderCards() then
		shouldShowMenu = React.useMemo(function(): boolean
			return v12 == "Focus" or v13 ~= Input.Pointer
		end, { v12, v13 })
	else
		shouldShowMenu = nil
	end

	local useMemo = React.useMemo
	local function fn(): boolean
		if
			not getFFlagPeoplePageEnablePersonSignalStore() and state2
			or v
			or not (props.getUniversesExposedTo and props.addUniverseToExposureList)
		then
			return false
		end

		local universesExposedTo = props.getUniversesExposedTo(Constants.PEOPLEPAGE.CARD_TOOLTIP.UNIVERSES_EXPOSED_TO_CARD_TOOLTIP)
		local count = 0

		for _, v14 in universesExposedTo do
			if v14 == game.GameId then
				return false
			end

			count += 1
		end

		if defineFastInt <= count then
			return false
		end

		props.addUniverseToExposureList(
			Constants.PEOPLEPAGE.CARD_TOOLTIP.UNIVERSES_EXPOSED_TO_CARD_TOOLTIP,
			game.GameId
		)

		return true
	end

	local v14

	if getFFlagPeoplePageEnablePersonSignalStore() then
		v14 = { props.getUniversesExposedTo, props.addUniverseToExposureList }
	else
		v14 = { state2, props.getUniversesExposedTo, props.addUniverseToExposureList }
	end

	local showTooltip = useMemo(fn, v14)

	local onDismissTooltip = React.useCallback(function()
		v = true

		if not getFFlagPeoplePageEnablePersonSignalStore() then
			setState(true)
		end
	end, {})

	React.useEffect(function()
		return function()
			onDismissTooltip()
		end
	end, {})

	local useCallback = React.useCallback
	local function fn2(p)
		local v15 = v7(v4, p.AbsoluteSize.X, medium)

		if FFlagSideSheetOpenPeoplePage then
			v6(v15)
		end
	end

	local v15

	if FFlagSideSheetOpenPeoplePage then
		v15 = { v7, v6, v4, medium }
	else
		v15 = { v7, v4, medium }
	end

	local onAbsoluteSizeChanged = useCallback(fn2, v15)
	local v16

	if getFFlagPeoplePageEnablePersonSignalStore() then
		v16 = {}

		v10.peopleSignalMap.iterateData(function(p: number, p2)
			local v17 = v16
			local v18 = "PersonCard_" .. p
			local createElement = React.createElement
			local v19

			if getFFlagPeoplePageLazyRenderCards() then
				v19 = LazyPersonCard
			else
				v19 = PersonCard
			end

			local v20 = {
				width = v9,
				person = p2.getPerson(),
				showTooltip = 0,
				onDismissTooltip = 0,
				layoutOrder = 0,
				scrollingFrameStore = 0,
				shouldShowMenu = 0,
				isCompactCardLayout = 0
			}
			local showTooltip2 = showTooltip

			if showTooltip2 then
				if LocalPlayer == nil then
					showTooltip2 = false
				else
					showTooltip2 = p == LocalPlayer.UserId
				end
			end

			v20.showTooltip = showTooltip2
			v20.onDismissTooltip = onDismissTooltip
			v20.layoutOrder = p2.getOrder
			local scrollingFrameStore

			if getFFlagPeoplePageLazyRenderCards() then
				scrollingFrameStore = props.scrollingFrameStore
			end

			v20.scrollingFrameStore = scrollingFrameStore
			local shouldShowMenu2

			if getFFlagPeoplePageLazyRenderCards() then
				shouldShowMenu2 = shouldShowMenu
			end

			v20.shouldShowMenu = shouldShowMenu2
			v20.isCompactCardLayout = state
			v17[v18] = createElement(v19, v20)
		end, false)
	else
		v16 = {}
	end

	if getFFlagPeoplePageEnablePersonSignalStore() then
		return (React.createElement(View, {
			tag = "size-full-0 auto-y",
			layout = {
				FillDirection = Enum.FillDirection.Horizontal,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, medium),
				Wraps = true
			},
			LayoutOrder = props.LayoutOrder,
			onAbsoluteSizeChanged = onAbsoluteSizeChanged
		}, v16))
	end

	local onContainerWidthChanged = React.useCallback(function(p: number)
		local v17 = v8(v4, p, medium)

		if FFlagSideSheetOpenPeoplePage then
			v6(v17)
		end
	end, FFlagSideSheetOpenPeoplePage and { v8, v6, v4, medium } or { v4, medium })

	local getElement = React.useCallback(function(p: number)
		local person

		if p > 0 and p <= #v11 then
			person = v11[p]
		end

		if person then
			return React.createElement(PersonCard, {
				width = v9,
				person = person,
				showTooltip = showTooltip,
				onDismissTooltip = onDismissTooltip,
				shouldShowMenu = shouldShowMenu,
				isCompactCardLayout = state
			})
		end

		return nil
	end, { v11, showTooltip, shouldShowMenu, onDismissTooltip, state })

	return (React.createElement(VirtualizedGrid, {
		scrollingFrameStore = props.scrollingFrameStore,
		itemWidth = v9,
		itemHeight = itemHeight,
		numColumns = numColumns,
		gapSize = medium,
		numItems = #v11,
		layoutOrder = props.LayoutOrder,
		onContainerWidthChanged = onContainerWidthChanged,
		getElement = getElement
	}))
end

return React.memo(PeopleCards)
