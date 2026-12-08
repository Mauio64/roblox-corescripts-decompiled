local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")
local ReactOtter = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/ReactOtter")
local ReactRoblox = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/ReactRoblox")
local Reactions = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Reactions")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SignalsReact")

local GetMessageReactionPickerStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetMessageReactionPickerStore")
local FocusedBubbleContext = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/Bubble/FocusedBubbleContext")
local MessageReactionChip = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/MessageReactions/MessageReactionChip")
local getFocusedMessageOffset = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/Utils/getFocusedMessageOffset")
local useMessageReactionPickerViewModel = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/MessageReactions/useMessageReactionPickerViewModel")

local stateLayerAffordance = Foundation.Enums.StateLayerAffordance

local vector2 = Vector2.new(1, 0)

local v5 = {
	frequency = 3,
	dampingRatio = 1,
	restingVelocityLimit = 0.05,
	restingPositionLimit = 0.0005
}

local function ignorePress() end

local function getAnchorPosition(p2, p3, p4)
	local v6 = p2.AbsolutePosition.X + (p3 and 0 or p2.AbsoluteSize.X)
	return Vector2.new(v6, p2.AbsolutePosition.Y) - p4.AbsolutePosition
end

local function toScale(p2, areaSize)
	local v6 = p2 / areaSize
	return UDim2.fromScale(v6.X, v6.Y)
end

local function getSlot(p2)
	local parent = p2.Parent

	if parent == nil or not parent:IsA("GuiObject") then
		return nil
	end

	return parent
end

local function OpenReactionPickerContent(props)
	local v6 = Foundation.Hooks.useTokens()
	local reducedMotion = Foundation.Hooks.usePreferences().reducedMotion
	local openPicker = props.openPicker
	local isOpen = props.isOpen
	local onClosed = props.onClosed

	local v7 = React.useCallback(function(p2)
		if p2 == 0 then
			onClosed()
		end
	end, { onClosed })
	local v8, v9 = ReactOtter.useAnimatedBinding(0, v7)
	React.useEffect(function()
		local v10 = isOpen and 1 or 0
		local v11 = if reducedMotion then ReactOtter.instant(v10) else ReactOtter.spring(v10, v5)
		v9(v11)
	end, { isOpen, reducedMotion })

	local state, setState = React.useState(nil)
	local v11 = useMessageReactionPickerViewModel(openPicker, isOpen, (React.useMemo(function()
		return { current = state }
	end, { state })))

	local v12 = React.useMemo(function()
		local bubble = openPicker.bubble
		local isIncoming = openPicker.isIncoming
		local overlay = props.overlay
		local v13 = bubble.AbsolutePosition.X + (isIncoming and 0 or bubble.AbsoluteSize.X)
		local v14 = Vector2.new(v13, bubble.AbsolutePosition.Y) - overlay.AbsolutePosition

		local current = props.messageAreaRef.current
		local v15

		if current then
			v15 = current.AbsolutePosition - props.overlay.AbsolutePosition
		else
			v15 = Vector2.zero
		end

		local absoluteSize = if current then current.AbsoluteSize else props.overlay.AbsoluteSize

		local v16 = v6.Size.Size_1000 + 2 * v6.Padding.Small + v6.Size.Size_300
		local v17 = math.max(
			getFocusedMessageOffset(v14.Y, bubble.AbsoluteSize.Y, v16, v6.Padding.Large, v15.Y + absoluteSize.Y),
			v15.Y - v14.Y
		)
		local v18 = if openPicker.isIncoming then v15.X + v6.Padding.XLarge else v14.X - v6.Padding.XSmall
		local parent = bubble.Parent

		if parent == nil or not parent:IsA("GuiObject") then
			parent = nil
		end

		local v19 = {
			homePosition = v14,
			openPosition = Vector2.new(v18, v14.Y + v17),
			slot = parent,
			slotOffset = 0,
			areaPosition = 0,
			areaSize = 0,
			bubbleSize = 0
		}
		local v20

		if parent then
			local isIncoming2 = openPicker.isIncoming
			local overlay2 = props.overlay
			local v21 = parent.AbsolutePosition.X + (isIncoming2 and 0 or parent.AbsoluteSize.X)
			v20 = v14 - (Vector2.new(v21, parent.AbsolutePosition.Y) - overlay2.AbsolutePosition)
		else
			v20 = Vector2.zero
		end

		v19.slotOffset = v20

		v19.areaPosition = v15
		v19.areaSize = absoluteSize
		v19.bubbleSize = bubble.AbsoluteSize
		return v19
	end, { openPicker, props.overlay, props.messageAreaRef, v6 })

	local v13 = React.useMemo(function()
		local slot = v12.slot
		return v8:map(function(p2)
			local v14

			if isOpen or slot == nil then
				v14 = v12.homePosition
			else
				local v15 = slot
				local isIncoming = openPicker.isIncoming
				local overlay = props.overlay
				local v16 = v15.AbsolutePosition.X + (isIncoming and 0 or v15.AbsoluteSize.X)
				v14 = Vector2.new(v16, v15.AbsolutePosition.Y) - overlay.AbsolutePosition + v12.slotOffset
			end

			local v15 = v14:Lerp(v12.openPosition, p2)

			if isOpen then
				v14 = v12.openPosition
			end

			if (v15 - v14).Magnitude < 0.5 then
				v15 = v14
			end

			return toScale(v15 - v12.areaPosition, v12.areaSize)
		end)
	end, { v8, v12, isOpen, openPicker, props.overlay })

	local v14 = not (v12.openPosition == v12.homePosition) and isOpen
	local v15 = React.useMemo(function()
		return { isUngrouped = v14 }
	end, { v14 })

	local v16 = React.useMemo(function()
		local backdrop = v6.Color.Common.Backdrop
		return v8:map(function(p2)
			return {
				Color3 = backdrop.Color3,
				Transparency = math.lerp(1, backdrop.Transparency, p2)
			}
		end)
	end, { v6, v8 })

	local v17 = if not openPicker.isIncoming then vector2 else nil

	local createElement = React.createElement
	local fragment = React.Fragment
	local createPortal = ReactRoblox.createPortal
	local v19 = {
		ReactionPickerBackdrop = React.createElement(Foundation.View, {
			tag = "size-full",
			backgroundStyle = v16,
			stateLayer = { affordance = stateLayerAffordance.None },
			onActivated = v11.onDismiss,
			isDisabled = not isOpen,
			ZIndex = 1,
			testId = "MessageReactionPickerBackdrop"
		}),
		ReactionPickerBarAnchor = React.createElement(Foundation.View, {
			Position = UDim2.fromOffset(v12.openPosition.X, v12.openPosition.Y),
			Size = UDim2.fromOffset(v12.bubbleSize.X, v12.bubbleSize.Y),
			AnchorPoint = v17,
			ref = setState
		}),
		ReactionPickerArea = 0
	}

	local createElement2 = React.createElement
	local view = Foundation.View
	local v21 = v12.areaPosition / props.overlay.AbsoluteSize
	local v20 = {
		Position = UDim2.fromScale(v21.X, v21.Y),
		Size = 0,
		tag = "clip",
		ZIndex = 2
	}
	local v22 = v12.areaSize / props.overlay.AbsoluteSize
	v20.Size = UDim2.fromScale(v22.X, v22.Y)
	v19.ReactionPickerArea = createElement2(view, v20, {
		ReactionPickerBubble = React.createElement(
			Foundation.View,
			{
				tag = "auto-xy",
				Position = v13,
				AnchorPoint = v17,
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
						{ value = v15 },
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
					stateLayer = { affordance = stateLayerAffordance.None },
					onActivated = ignorePress,
					ZIndex = 2,
					testId = "MessageReactionPickerBubbleShield"
				})
			}
		)
	})
	return createElement(fragment, nil, {
		Overlay = createPortal(v19, props.overlay),
		Picker = React.createElement(Reactions.ReactionPickerPopover, v11)
	})
end

local function OpenReactionPicker(props)
	local v6 = Foundation.Hooks.useOverlay()

	if v6 == nil then
		return nil
	end

	return React.createElement(OpenReactionPickerContent, {
		messageAreaRef = props.messageAreaRef,
		openPicker = props.openPicker,
		isOpen = props.isOpen,
		onClosed = props.onClosed,
		overlay = v6
	})
end

local function MessageReactionPicker(p2)
	local v6 = GetMessageReactionPickerStore(false)
	local v7 = SignalsReact.useSignalState(v6.getOpenPicker)
	local v8 = SignalsReact.useSignalState(v6.getShownPicker)

	if v8 == nil then
		return nil
	end

	return React.createElement(OpenReactionPicker, {
		messageAreaRef = p2.messageAreaRef,
		openPicker = v8,
		isOpen = v7 ~= nil,
		onClosed = v6.onPickerClosed
	})
end

return React.memo(MessageReactionPicker)
