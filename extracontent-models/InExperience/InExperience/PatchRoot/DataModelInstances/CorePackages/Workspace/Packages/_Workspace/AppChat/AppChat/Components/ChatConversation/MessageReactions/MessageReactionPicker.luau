local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)
local ReactOtter = require(parent.ReactOtter)
local ReactRoblox = require(parent.ReactRoblox)
local Reactions = require(parent.Reactions)
local SignalsReact = require(parent.SignalsReact)

local GetMessageReactionPickerStore = require(AppChat.Stores.GetMessageReactionPickerStore)
local FocusedBubbleContext = require(script.Parent.Parent.Bubble.FocusedBubbleContext)
local MessageReactionChip = require(script.Parent.MessageReactionChip)
local getFocusedMessageOffset = require(script.Parent.Parent.Utils.getFocusedMessageOffset)
local useMessageReactionPickerViewModel = require(script.Parent.useMessageReactionPickerViewModel)

local StateLayerAffordance = Foundation.Enums.StateLayerAffordance

local vector2 = Vector2.new(1, 0)

local v = {
	frequency = 3,
	dampingRatio = 1,
	restingVelocityLimit = 0.05,
	restingPositionLimit = 0.0005
}

local function ignorePress() end

local function getAnchorPosition(p, isIncoming: boolean, overlay) -- 3 equivalent calls inferred from this helper
	local v2 = p.AbsolutePosition.X + (isIncoming and 0 or p.AbsoluteSize.X)
	return Vector2.new(v2, p.AbsolutePosition.Y) - overlay.AbsolutePosition
end

local function toScale(vector2_2: Vector2, areaSize: Vector2) -- 2 equivalent calls inferred from this helper
	local v2 = vector2_2 / areaSize
	return UDim2.fromScale(v2.X, v2.Y)
end

local function getSlot(bubble) -- 1 equivalent call inferred from this helper
	local parent2 = bubble.Parent

	if parent2 == nil or not parent2:IsA("GuiObject") then
		return nil
	end

	return parent2
end

local function OpenReactionPickerContent(props)
	local v2 = Foundation.Hooks.useTokens()
	local reducedMotion = Foundation.Hooks.usePreferences().reducedMotion
	local openPicker = props.openPicker
	local isOpen = props.isOpen
	local onClosed = props.onClosed

	local v3 = React.useCallback(function(p: number)
		if p == 0 then
			onClosed()
		end
	end, { onClosed })
	local v4, v5 = ReactOtter.useAnimatedBinding(0, v3)
	React.useEffect(function()
		local v6 = isOpen and 1 or 0
		local v7

		if reducedMotion then
			v7 = ReactOtter.instant(v6)
		else
			v7 = ReactOtter.spring(v6, v)
		end

		v5(v7)
	end, { isOpen, reducedMotion })

	local state, setState = React.useState(nil)
	local v6 = useMessageReactionPickerViewModel(openPicker, isOpen, (React.useMemo(function()
		return { current = state }
	end, { state })))

	local v7 = React.useMemo(function()
		local bubble = openPicker.bubble
		local anchorPosition = getAnchorPosition(bubble, openPicker.isIncoming, props.overlay) -- inferred equivalent call

		local current = props.messageAreaRef.current
		local areaPosition

		if current then
			areaPosition = current.AbsolutePosition - props.overlay.AbsolutePosition
		else
			areaPosition = Vector2.zero
		end

		local absoluteSize

		if current then
			absoluteSize = current.AbsoluteSize
		else
			absoluteSize = props.overlay.AbsoluteSize
		end

		local v7 = v2.Size.Size_1000 + 2 * v2.Padding.Small + v2.Size.Size_300
		local v8 = math.max(
			getFocusedMessageOffset(
				anchorPosition.Y,
				bubble.AbsoluteSize.Y,
				v7,
				v2.Padding.Large,
				areaPosition.Y + absoluteSize.Y
			),
			areaPosition.Y - anchorPosition.Y
		)
		local v9

		if openPicker.isIncoming then
			v9 = areaPosition.X + v2.Padding.XLarge
		else
			v9 = anchorPosition.X - v2.Padding.XSmall
		end

		local slot = getSlot(bubble) -- inferred equivalent call
		local v10 = {
			homePosition = anchorPosition,
			openPosition = Vector2.new(v9, anchorPosition.Y + v8),
			slot = slot,
			slotOffset = 0,
			areaPosition = 0,
			areaSize = 0,
			bubbleSize = 0
		}
		local slotOffset

		if slot then
			slotOffset = anchorPosition - getAnchorPosition(slot, openPicker.isIncoming, props.overlay) -- inferred equivalent call
		else
			slotOffset = Vector2.zero
		end

		v10.slotOffset = slotOffset

		v10.areaPosition = areaPosition
		v10.areaSize = absoluteSize
		v10.bubbleSize = bubble.AbsoluteSize
		return v10
	end, { openPicker, props.overlay, props.messageAreaRef, v2 })

	local position = React.useMemo(function()
		local slot = v7.slot
		return v4:map(function(p: number)
			local v8

			if isOpen or slot == nil then
				v8 = v7.homePosition
			else
				v8 = getAnchorPosition(slot, openPicker.isIncoming, props.overlay) + v7.slotOffset -- inferred equivalent call
			end

			local v9 = v8:Lerp(v7.openPosition, p)

			if isOpen then
				v8 = v7.openPosition
			end

			if (v9 - v8).Magnitude < 0.5 then
				v9 = v8
			end

			return toScale(v9 - v7.areaPosition, v7.areaSize)
		end)
	end, { v4, v7, isOpen, openPicker, props.overlay })
	local isUngrouped

	if v7.openPosition == v7.homePosition then
		isUngrouped = false
	else
		isUngrouped = isOpen
	end

	local v8 = React.useMemo(function()
		return { isUngrouped = isUngrouped }
	end, { isUngrouped })

	local backgroundStyle = React.useMemo(function()
		local backdrop = v2.Color.Common.Backdrop
		return v4:map(function(p: number)
			return {
				Color3 = backdrop.Color3,
				Transparency = math.lerp(1, backdrop.Transparency, p)
			}
		end)
	end, { v2, v4 })
	local anchorPoint

	if not openPicker.isIncoming then
		anchorPoint = vector2
	end

	return React.createElement(React.Fragment, nil, {
		Overlay = ReactRoblox.createPortal({
			ReactionPickerBackdrop = React.createElement(Foundation.View, {
				tag = "size-full",
				backgroundStyle = backgroundStyle,
				stateLayer = { affordance = StateLayerAffordance.None },
				onActivated = v6.onDismiss,
				isDisabled = not isOpen,
				ZIndex = 1,
				testId = "MessageReactionPickerBackdrop"
			}),
			ReactionPickerBarAnchor = React.createElement(Foundation.View, {
				Position = UDim2.fromOffset(v7.openPosition.X, v7.openPosition.Y),
				Size = UDim2.fromOffset(v7.bubbleSize.X, v7.bubbleSize.Y),
				AnchorPoint = anchorPoint,
				ref = setState
			}),
			ReactionPickerArea = React.createElement(
				Foundation.View,
				{
					Position = toScale(v7.areaPosition, props.overlay.AbsoluteSize), -- inferred equivalent call
					Size = toScale(v7.areaSize, props.overlay.AbsoluteSize), -- inferred equivalent call
					tag = "clip",
					ZIndex = 2
				},
				{
					ReactionPickerBubble = React.createElement(
						Foundation.View,
						{
							tag = "auto-xy",
							Position = position,
							AnchorPoint = anchorPoint,
							testId = "MessageReactionPickerBubble"
						},
						{
							Message = React.createElement(Foundation.View, {
								tag = {
									["col auto-xy"] = true,
									["align-x-left"] = openPicker.isIncoming,
									["align-x-right"] = not openPicker.isIncoming
								}
							}, {
								Bubble = React.createElement(
									FocusedBubbleContext.Provider,
									{ value = v8 },
									openPicker.renderBubble()
								),
								ReactionChip = React.createElement(MessageReactionChip, {
									conversationId = openPicker.conversationId,
									messageId = openPicker.messageId,
									isIncoming = openPicker.isIncoming,
									layoutOrder = 1,
									isDisabled = true
								})
							}),
							InputShield = React.createElement(Foundation.View, {
								tag = "size-full",
								stateLayer = { affordance = StateLayerAffordance.None },
								onActivated = ignorePress,
								ZIndex = 2,
								testId = "MessageReactionPickerBubbleShield"
							})
						}
					)
				}
			)
		}, props.overlay),
		Picker = React.createElement(Reactions.ReactionPickerPopover, v6)
	})
end

local function OpenReactionPicker(props)
	local overlay = Foundation.Hooks.useOverlay()

	if overlay == nil then
		return nil
	end

	return React.createElement(OpenReactionPickerContent, {
		messageAreaRef = props.messageAreaRef,
		openPicker = props.openPicker,
		isOpen = props.isOpen,
		onClosed = props.onClosed,
		overlay = overlay
	})
end

local function MessageReactionPicker(p)
	local messageReactionPickerStore = GetMessageReactionPickerStore(false)
	local v2 = SignalsReact.useSignalState(messageReactionPickerStore.getOpenPicker)
	local openPicker = SignalsReact.useSignalState(messageReactionPickerStore.getShownPicker)

	if openPicker == nil then
		return nil
	end

	return React.createElement(OpenReactionPicker, {
		messageAreaRef = p.messageAreaRef,
		openPicker = openPicker,
		isOpen = v2 ~= nil,
		onClosed = messageReactionPickerStore.onPickerClosed
	})
end

return React.memo(MessageReactionPicker)
