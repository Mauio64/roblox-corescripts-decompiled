local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local parent = PeopleReactView.Parent

local React = require(parent.React)

local RobloxAppEnums = require(parent.RobloxAppEnums)
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useDeviceOrientation = RobloxAppHooks.useDeviceOrientation

local Foundation = require(parent.Foundation)
local View = Foundation.View
local useScaledValue = Foundation.Hooks.useScaledValue
local useTokens = Foundation.Hooks.useTokens

local Constants = require(PeopleReactView.Constants)
local FFlagPeopleListButtonOverflow = require(PeopleReactView.Flags.FFlagPeopleListButtonOverflow)
local useCardWidth = require(PeopleReactView.Hooks.useCardWidth)
local usePeopleWindowWidth = require(PeopleReactView.Hooks.usePeopleWindowWidth)
local getPersonCardHeight = require(PeopleReactView.Utils.getPersonCardHeight)
local getPersonRowPlaceholderTag = require(PeopleReactView.Utils.getPersonRowPlaceholderTag)
local isPeoplePageCompact = require(PeopleReactView.Utils.isPeoplePageCompact)
local resolveMinimumCardWidth = require(PeopleReactView.Utils.resolveMinimumCardWidth)

local v = Constants.PEOPLEPAGE.PEOPLE_CARDS.MAX_CARD_COLUMNS * Constants.PEOPLEPAGE.PEOPLE_CARDS.PLACEHOLDER_CARD_ROW_COUNT
local PLACEHOLDER_ROW_COUNT = Constants.PEOPLEPAGE.PERSON_ROW.PLACEHOLDER_ROW_COUNT

local function PeoplePagePlaceholder(p)
	local v2 = useTokens()
	local medium = v2.Gap.Medium

	local v3 = useDeviceOrientation() == RobloxAppEnums.DeviceOrientationMode.Portrait
	local v4, ref = usePeopleWindowWidth()

	local v5 = v3 or FFlagPeopleListButtonOverflow and isPeoplePageCompact(v4)

	local v6 = useScaledValue(Constants.PEOPLEPAGE.PEOPLE_CARDS.MINIMUM_CARD_WIDTH)
	local minimumCardWidth = resolveMinimumCardWidth(p.minimumCardWidth, v6, v2.Config.UI.Scale)

	local v7, v8 = useCardWidth()
	local size = React.useMemo(function()
		return v7:map(function(p2: number)
			return UDim2.fromOffset(p2, getPersonCardHeight(p2, v2))
		end)
	end, { v7, v2 })

	local onAbsoluteSizeChanged = React.useCallback(function(p2)
		v8(minimumCardWidth, p2.AbsoluteSize.X, medium)
	end, { v8, minimumCardWidth, medium })
	local v9

	if p.peoplePageLayout == nil then
		v9 = false
	else
		v9 = p.peoplePageLayout == Enum.PeoplePageLayout.Card
	end

	local v10 = p.peoplePageLayout ~= nil

	local children = {}

	for i = 1, 2 do
		children["CoreButton" .. i] = React.createElement(View, {
			tag = "flex-x-fill grow size-0-1200 radius-medium bg-surface-200",
			LayoutOrder = i,
			testId = "peoplePagePlaceholderCoreButton"
		})
	end

	local v11 = {
		Title = React.createElement(View, {
			tag = "radius-small bg-surface-100",
			Size = UDim2.fromOffset(v2.Size.Size_1400 * 2, v2.Size.Size_350),
			LayoutOrder = 1
		})
	}

	if v10 then
		v11.LayoutToggle = React.createElement(
			View,
			{
				tag = "row gap-xxsmall auto-xy padding-xsmall radius-medium bg-shift-100",
				LayoutOrder = 2,
				testId = "peoplePagePlaceholderLayoutToggle"
			},
			{
				Card = React.createElement(View, {
					tag = "size-1000-1000 radius-medium",
					LayoutOrder = 1,
					testId = "peoplePagePlaceholderLayoutToggleCard"
				}),
				List = React.createElement(View, {
					tag = "size-1000-1000 radius-medium",
					LayoutOrder = 2,
					testId = "peoplePagePlaceholderLayoutToggleList"
				})
			}
		)
	end

	local people

	if v9 then
		local children2 = {}

		for i = 1, v do
			children2["Card" .. i] = React.createElement(View, {
				tag = "radius-medium bg-surface-100",
				Size = size,
				LayoutOrder = i,
				testId = "peoplePagePlaceholderCard"
			})
		end

		people = React.createElement(View, {
			tag = "size-full-0 auto-y",
			layout = {
				FillDirection = Enum.FillDirection.Horizontal,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, medium),
				Wraps = true
			},
			LayoutOrder = 2,
			onAbsoluteSizeChanged = onAbsoluteSizeChanged
		}, children2)
	else
		local personRowPlaceholderTag = getPersonRowPlaceholderTag(v5)
		local children2 = {}

		for i = 1, PLACEHOLDER_ROW_COUNT do
			children2["Row" .. i] = React.createElement(View, {
				tag = personRowPlaceholderTag,
				LayoutOrder = i,
				testId = "peoplePagePlaceholderRow"
			})
		end

		people = React.createElement(View, {
			tag = "col gap-small size-full-0 auto-y",
			LayoutOrder = 2
		}, children2)
	end

	local createElement = React.createElement
	local v12 = {
		tag = {
			["col size-full-0 auto-y padding-bottom-small"] = true,
			["padding-x-medium"] = not v3
		},
		testId = "peoplePagePlaceholder",
		ref = 0
	}

	if not FFlagPeopleListButtonOverflow then
		ref = nil
	end

	v12.ref = ref
	return createElement(View, v12, {
		Header = React.createElement(
			View,
			{ tag = "col gap-large size-full-0 auto-y padding-bottom-large", LayoutOrder = 1 },
			{
				CoreButtons = React.createElement(
					View,
					{ tag = "row gap-large size-full-0 auto-y", LayoutOrder = 1 },
					children
				),
				TitleRow = React.createElement(
					View,
					{
						tag = "row flex-x-between align-y-center size-full-0 auto-y",
						LayoutOrder = 2
					},
					v11
				)
			}
		),
		People = people
	})
end

return React.memo(PeoplePagePlaceholder)
