local HttpService = game:GetService("HttpService")

require(script.Parent.chatTypes)

local function getPastedText(item) -- 1 equivalent call inferred from this helper
	if item.type == "resource" and string.sub(item.resource.uri, 1, 12) == "pasted-text:" then
		return item.resource.text
	end

	return nil
end

local PastedTextAttachment = {}

function PastedTextAttachment.create(text: string)
	return {
		type = "resource",
		resource = {
			uri = "pasted-text:" .. HttpService:GenerateGUID(false),
			text = text,
			mimeType = "text/plain"
		}
	}
end

PastedTextAttachment.getPastedText = getPastedText

function PastedTextAttachment.hasPastedText(items): boolean
	for _, item in items do
		if getPastedText(item) ~= nil then -- inferred equivalent call
			return true
		end
	end

	return false
end

return PastedTextAttachment
