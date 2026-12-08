local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local parent = ChatUIPrimitives.Parent
local React = require(parent.React)
local Foundation = require(parent.Foundation)
require(parent.Signals)
local ReactUtils = require(parent.ReactUtils)
local createNextOrder = ReactUtils.createNextOrder

require(script.Parent.Parent.groupMessages)

local FFlagExpChatMessageAvatarAdornment = require(ChatUIPrimitives.Flags.FFlagExpChatMessageAvatarAdornment)
local MessageAvatar = require(script.Parent.Parent.Parent.Adornments.MessageAvatar)
local BubbleAvatar = require(script.Parent.BubbleAvatar)
local Sizing = require(script.Parent.Parent.Parent.Sizing)
local BubbleStyleContext = require(script.Parent.BubbleStyleContext)
local BubbleUsername = require(script.Parent.BubbleUsername)
local BubbleView = require(script.Parent.BubbleView)
local ReplyQuote = require(script.Parent.Parent.Reply.ReplyQuote)
local getBubbleTone = require(script.Parent.getBubbleTone)
local useMessageBubbleViewModel = require(script.Parent.useMessageBubbleViewModel)
local useFinishMessageRenderIntervals = require(script.Parent.Parent.useFinishMessageRenderIntervals)
local FinishMessageRenderIntervals = require(script.Parent.Parent.FinishMessageRenderIntervals)
local MessageRenderedContext = require(script.Parent.Parent.MessageRenderedContext)
local FFlagExpChatMessageListScrollParity = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListScrollParity)
local FFlagExpChatMessageListFinishIntervals = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListFinishIntervals)
local withMessageContent = require(script.Parent.Parent.Parent.ContentKinds.withMessageContent)
local PlainTextContentModel = require(script.Parent.Parent.Parent.ContentKinds.PlainText.PlainTextContentModel)
local PlainTextBubble = require(script.Parent.Parent.Parent.ContentKinds.PlainText.PlainTextBubble)
local PresetContentModel = require(script.Parent.Parent.Parent.ContentKinds.Preset.PresetContentModel)
local PresetBubble = require(script.Parent.Parent.Parent.ContentKinds.Preset.PresetBubble)
local EmojiContentModel = require(script.Parent.Parent.Parent.ContentKinds.Emoji.EmojiContentModel)
local EmojiBubble = require(script.Parent.Parent.Parent.ContentKinds.Emoji.EmojiBubble)

local v = {
	plainText = withMessageContent(PlainTextBubble, PlainTextContentModel.getDetail),
	preset = withMessageContent(PresetBubble, PresetContentModel.getDetail),
	emoji = withMessageContent(EmojiBubble, EmojiContentModel.getDetail)
}

local function MessageBubbleItem(p)
	local v2 = useMessageBubbleViewModel(p.itemSignal)
	local v3

	if FFlagExpChatMessageListFinishIntervals then
		v3 = React.useContext(MessageRenderedContext)
	end

	if FFlagExpChatMessageListScrollParity and not FFlagExpChatMessageListFinishIntervals then
		useFinishMessageRenderIntervals(p.itemSignal)
	end

	local v4 = Foundation.Hooks.useTokens()
	local v5 = Sizing.useSizing()
	local v6 = v5.density == "compact"
	local nextOrder = createNextOrder()
	local v7 = v2.deliveryState == "sending"
	local v8 = React.useMemo(function()
		local bubbleTone = getBubbleTone(v2.isObservingUser, v4, v7)
		return {
			backgroundStyle = bubbleTone.backgroundStyle,
			style = { textStyle = bubbleTone.textStyle }
		}
	end, { v2.isObservingUser, v4, v7 })

	local children = {}

	for k, content in v2.contents do
		local v9 = v[content.kind]

		if v9 then
			children["content" .. k] = React.createElement(v9, {
				getContent = content.getContent,
				LayoutOrder = k
			})
		end
	end

	local v9 = v2.alignment == "right"
	local isFirst = v2.groupPosition.isFirst
	local nextOrder2 = createNextOrder()
	local children2 = {}

	if v2.replyText ~= nil then
		children2.Reply = React.createElement(ReplyQuote.Bubble, {
			text = v2.replyText,
			label = v2.replyLabel,
			isObservingUser = v2.isObservingUser,
			LayoutOrder = nextOrder2()
		})
	end

	if v2.showUsername then
		children2.Username = React.createElement(BubbleUsername, {
			getIdentity = v2.getIdentity,
			LayoutOrder = nextOrder2(),
			testId = "bubble-username"
		})
	end

	children2.Bubble = React.createElement(
		BubbleView,
		{
			backgroundStyle = v8.backgroundStyle,
			cornerRadii = v2.cornerRadii,
			LayoutOrder = nextOrder2(),
			testId = "message-bubble"
		},
		children
	)

	local children3 = {}

	if not v2.isObservingUser then
		if FFlagExpChatMessageAvatarAdornment then
			children3.Avatar = React.createElement(MessageAvatar, {
				getIdentity = v2.getIdentity,
				visible = v2.showAvatar,
				sizeTag = v5.avatar.tag,
				LayoutOrder = nextOrder(),
				testId = "bubble-avatar"
			})
		else
			children3.Avatar = React.createElement(BubbleAvatar, {
				getIdentity = v2.getIdentity,
				visible = v2.showAvatar,
				LayoutOrder = nextOrder(),
				testId = "bubble-avatar"
			})
		end
	end

	children3.Stack = React.createElement(Foundation.View, {
		tag = {
			["col align-x-right gap-xxsmall auto-xy"] = v9,
			["col align-x-left gap-xxsmall auto-xy"] = not v9
		},
		LayoutOrder = nextOrder()
	}, children2)

	local createElement = React.createElement
	local provider = BubbleStyleContext.Context.Provider
	local v10 = { value = v8.style }
	local v11 = {
		Row = React.createElement(Foundation.View, {
			tag = {
				["size-full-0 auto-y"] = true,
				["col align-x-right"] = v9,
				["row align-x-left align-y-bottom"] = not v9,
				["gap-xsmall"] = not (v9 or v6),
				["gap-xxsmall"] = not v9 and v6,
				["padding-top-small"] = isFirst,
				["padding-top-xxsmall"] = not isFirst
			},
			testId = "message-bubble-row"
		}, children3),
		Finish = 0
	}
	local finish

	if FFlagExpChatMessageListFinishIntervals and (FFlagExpChatMessageListScrollParity or v3 ~= nil) then
		finish = React.createElement(FinishMessageRenderIntervals, { itemSignal = p.itemSignal })
	end

	v11.Finish = finish
	return createElement(provider, v10, v11)
end

return MessageBubbleItem
