local parent = script.Parent.Parent

local MessageDraftModel = require(parent.ChatUIPrimitives.MessageDraftModel)
local MessageEnvelopeModel = require(parent.ChatUIPrimitives.MessageEnvelopeModel)
local PlainTextContentModel = require(parent.ChatUIPrimitives.PlainTextContentModel)
local PresetContentModel = require(parent.ChatUIPrimitives.PresetContentModel)
local SystemContentModel = require(parent.ChatUIPrimitives.SystemContentModel)

require(parent.ChatUIPrimitives)
require(script.Parent.Message)
local stripRichText = require(script.Parent.stripRichText)
local unescapeRichText = require(script.Parent.unescapeRichText)

local function displayNameFromPrefix(prefixText: string?) -- 1 equivalent call inferred from this helper
	if prefixText == nil then
		return ""
	end

	local v = string.gsub(stripRichText(prefixText), "^%s+", "")
	return (string.gsub(v, "[%s:]+$", ""))
end

local function authorOf(data) -- 1 equivalent call inferred from this helper
	if data.senderUserId == nil then
		return nil
	end

	local displayName = displayNameFromPrefix(data.prefixText) -- inferred equivalent call

	if displayName == "" then
		return nil
	end

	return { userId = data.senderUserId, displayName = displayName }
end

local function isPreset(p): boolean -- 2 equivalent calls inferred from this helper
	return p.presetId ~= nil and p.presetId ~= ""
end

local function plainTextContentOf(data)
	local v = PlainTextContentModel.fromText(unescapeRichText(data.content))
	local plainText = v.plainText
	local translation = data.translation

	if translation ~= nil then
		plainText.translatedText = { text = unescapeRichText(translation) }
	end

	if not data.wasRewritten then
		return v
	end

	plainText.wasRewritten = true
	local originalText = data.originalText

	if originalText ~= nil then
		plainText.originalText = { text = unescapeRichText(originalText) }
	end

	return v
end

local function draftOf(data) -- 1 equivalent call inferred from this helper
	if isPreset(data) then -- inferred equivalent call
		return MessageDraftModel.fromPreset(data.presetId, unescapeRichText(data.content))
	end

	return MessageDraftModel.fromPlainText(unescapeRichText(data.content))
end

local function toEnvelope(data, sentAtUnixMilliseconds: number)
	if data.messageType == "user" then
		local author = authorOf(data) -- inferred equivalent call

		if data.status == nil then
			local incoming = MessageEnvelopeModel.incoming
			local v = {
				id = data.messageId,
				sentAtUnixMilliseconds = sentAtUnixMilliseconds,
				author = author,
				contents = 0
			}
			local preset = isPreset(data) -- inferred equivalent call
			local v2

			if preset then
				v2 = PresetContentModel.fromPreset(data.presetId, unescapeRichText(data.content))
			else
				v2 = plainTextContentOf(data)
			end

			v.contents = { v2 }
			return incoming(v)
		else
			local v = MessageEnvelopeModel.sending(data.messageId, draftOf(data), author, sentAtUnixMilliseconds) -- inferred equivalent call

			if data.status == "failed" then
				return MessageEnvelopeModel.failed(v, sentAtUnixMilliseconds)
			end

			return v
		end
	else
		local v

		if data.textChatMessageInstance == nil then
			v = SystemContentModel.fromSystem(data.content, data.iconName)
		else
			v = SystemContentModel.fromRichText(data.content, data.iconName)
		end

		return MessageEnvelopeModel.incoming({
			id = data.messageId,
			sentAtUnixMilliseconds = sentAtUnixMilliseconds,
			author = nil,
			contents = { v }
		})
	end
end

local function sentAtOf(data) -- 1 equivalent call inferred from this helper
	if data.direction == "incoming" then
		return data.payload.message.sentAtUnixMilliseconds
	end

	return data.delivery.attemptedAtUnixMilliseconds
end

local function createProjector()
	local v = {}
	setmetatable(v, { __mode = "k" })

	return function(list)
		local result = table.create(#list)
		local v2 = -1e999

		for k, item in list do
			v2 = math.max(item.timestamp.UnixTimestampMillis, v2 + 1)

			local v3 = v[item]

			if v3 == nil then
				v3 = toEnvelope(item, v2)
				v[item] = v3
			elseif sentAtOf(v3) ~= v2 then -- inferred equivalent call
				v3 = toEnvelope(item, v2)
				v[item] = v3
			end

			result[k] = v3
		end

		return result
	end
end

return {
	createProjector = createProjector,
	toMessageEnvelopes = function(p)
		return createProjector()(p)
	end,
	displayNameFromPrefix = displayNameFromPrefix
}
