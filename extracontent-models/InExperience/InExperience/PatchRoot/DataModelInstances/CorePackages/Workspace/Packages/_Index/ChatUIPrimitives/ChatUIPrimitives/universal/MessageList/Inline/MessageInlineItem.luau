local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local parent = ChatUIPrimitives.Parent
local React = require(parent.React)
local Foundation = require(parent.Foundation)
require(parent.Signals)
local ReactUtils = require(parent.ReactUtils)
local createNextOrder = ReactUtils.createNextOrder

require(script.Parent.Parent.groupMessages)

local IdentityInline = require(script.Parent.Parent.Parent.Identity.IdentityInline)
local ReplyQuote = require(script.Parent.Parent.Reply.ReplyQuote)
local useMessageInlineViewModel = require(script.Parent.useMessageInlineViewModel)
local useFinishMessageRenderIntervals = require(script.Parent.Parent.useFinishMessageRenderIntervals)
local FinishMessageRenderIntervals = require(script.Parent.Parent.FinishMessageRenderIntervals)
local MessageRenderedContext = require(script.Parent.Parent.MessageRenderedContext)
local FFlagExpChatMessageListScrollParity = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListScrollParity)
local FFlagExpChatMessageListFinishIntervals = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListFinishIntervals)
local withMessageContent = require(script.Parent.Parent.Parent.ContentKinds.withMessageContent)
local PlainTextContentModel = require(script.Parent.Parent.Parent.ContentKinds.PlainText.PlainTextContentModel)
local PlainTextInline = require(script.Parent.Parent.Parent.ContentKinds.PlainText.PlainTextInline)
local PresetContentModel = require(script.Parent.Parent.Parent.ContentKinds.Preset.PresetContentModel)
local PresetInline = require(script.Parent.Parent.Parent.ContentKinds.Preset.PresetInline)
local EmojiContentModel = require(script.Parent.Parent.Parent.ContentKinds.Emoji.EmojiContentModel)
local EmojiInline = require(script.Parent.Parent.Parent.ContentKinds.Emoji.EmojiInline)

local v = {
	plainText = withMessageContent(PlainTextInline, PlainTextContentModel.getDetail),
	preset = withMessageContent(PresetInline, PresetContentModel.getDetail),
	emoji = withMessageContent(EmojiInline, EmojiContentModel.getDetail)
}

local function MessageInlineItem(p)
	local v2 = useMessageInlineViewModel(p.itemSignal)
	local v3

	if FFlagExpChatMessageListFinishIntervals then
		v3 = React.useContext(MessageRenderedContext)
	end

	if FFlagExpChatMessageListScrollParity and not FFlagExpChatMessageListFinishIntervals then
		useFinishMessageRenderIntervals(p.itemSignal)
	end

	local nextOrder = createNextOrder()

	local children = {}

	for k, content in v2.contents do
		local v4 = v[content.kind]

		if v4 then
			children["content" .. k] = React.createElement(v4, {
				getContent = content.getContent,
				LayoutOrder = k
			})
		end
	end

	local children2 = {}

	if v2.hasIdentity then
		children2.Identity = React.createElement(IdentityInline, {
			getIdentity = v2.getIdentity,
			LayoutOrder = nextOrder()
		})
	end

	children2.Message = React.createElement(
		Foundation.View,
		{ tag = "col grow size-0 auto-y", LayoutOrder = nextOrder() },
		children
	)

	local createElement = React.createElement
	local view = Foundation.View
	local reply

	if v2.replyText ~= nil then
		reply = React.createElement(ReplyQuote.Inline, { text = v2.replyText, LayoutOrder = 1 })
	end

	local v4 = {
		Reply = reply,
		Row = React.createElement(
			Foundation.View,
			{ tag = "row align-x-left gap-xsmall size-full-0 auto-y", LayoutOrder = 2 },
			children2
		),
		Finish = 0
	}
	local finish

	if FFlagExpChatMessageListFinishIntervals and (FFlagExpChatMessageListScrollParity or v3 ~= nil) then
		finish = React.createElement(FinishMessageRenderIntervals, { itemSignal = p.itemSignal })
	end

	v4.Finish = finish
	return createElement(view, { tag = "col size-full-0 auto-y" }, v4)
end

return MessageInlineItem
