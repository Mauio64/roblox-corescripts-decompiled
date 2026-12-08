local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Visibility = Foundation.Enums.Visibility

local ItemSlotCard = require(AvatarWorkshop.Components.ItemSlots.ItemSlotCard)
local getSlotsHiddenOnScroll = require(AvatarWorkshop.Utils.getSlotsHiddenOnScroll)
local ItemSlotsLayoutContext = require(script.Parent.ItemSlotsLayoutContext)
local useSlidingOffset = require(script.Parent.useSlidingOffset)

local v = 0

local function ItemSlotsLayout(props)
	local v2 = useTokens()

	local ref = React.useRef(nil)
	local state, setState = React.useState(v)
	local state2, setState2 = React.useState(false)
	local ref2 = React.useRef(getSlotsHiddenOnScroll.getInitialState())

	local onAbsoluteSizeChanged = React.useCallback(function(p)
		local y = p.AbsoluteSize.Y

		if y == 0 then
			return
		end

		v = y
		setState(y)
	end, {})

	local onContentScrolled = React.useCallback(function(data)
		local v3 = data.AbsoluteCanvasSize.Y - data.AbsoluteWindowSize.Y

		local nextState = getSlotsHiddenOnScroll.getNextState(ref2.current, data.CanvasPosition.Y, v3, state)
		ref2.current = nextState
		setState2(nextState.isHidden)
	end, { state })

	local showRow = React.useCallback(function()
		ref2.current = getSlotsHiddenOnScroll.getInitialState()
		setState2(false)
	end, {})

	React.useEffect(function()
		showRow()
	end, { props.contentKey, showRow })

	useSlidingOffset(ref, not state2 and 0 or -state, state2)

	local v3 = React.useMemo(function()
		return {
			contentInsetTop = state,
			isRowHidden = state2,
			onContentScrolled = onContentScrolled,
			showRow = showRow
		}
	end, { state, state2, onContentScrolled, showRow })

	local children = {
		Padding = React.createElement("UIPadding", {
			PaddingTop = UDim.new(0, v2.Padding.Medium),
			PaddingBottom = UDim.new(0, v2.Padding.Medium),
			PaddingLeft = UDim.new(0, v2.Padding.XLarge),
			PaddingRight = UDim.new(0, v2.Padding.XLarge)
		})
	}

	for k, slot in props.slots do
		children[tostring(slot.id)] = React.createElement(ItemSlotCard, {
			id = slot.id,
			text = slot.text,
			slotType = slot.slotType,
			slotContent = slot.content,
			onActivated = props.onSlotActivated,
			selected = props.activeSlotIds[slot.id] == true,
			LayoutOrder = k
		})
	end

	return React.createElement(Foundation.View, { tag = "size-full clip" }, {
		ContentContainer = React.createElement(Foundation.View, { tag = "size-full", ZIndex = 1 }, {
			Provider = React.createElement(ItemSlotsLayoutContext.Provider, { value = v3 }, props.children)
		}),
		SlotsContainer = React.createElement(Foundation.View, {
			tag = "size-full-0 auto-y bg-surface-100",
			ZIndex = 2,
			onAbsoluteSizeChanged = onAbsoluteSizeChanged,
			ref = ref,
			testId = props.testId
		}, {
			Slots = React.createElement(Foundation.ScrollView, {
				tag = "size-full-0 auto-y bg-shift-100",
				layout = {
					FillDirection = Enum.FillDirection.Horizontal,
					Padding = UDim.new(0, v2.Gap.Small),
					SortOrder = Enum.SortOrder.LayoutOrder
				},
				scroll = {
					AutomaticSize = Enum.AutomaticSize.Y,
					AutomaticCanvasSize = Enum.AutomaticSize.X,
					CanvasSize = UDim2.fromScale(0, 0),
					ScrollingDirection = Enum.ScrollingDirection.X,
					scrollBarVisibility = Visibility.None
				}
			}, children)
		})
	})
end

return ItemSlotsLayout
