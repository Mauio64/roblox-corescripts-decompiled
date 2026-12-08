local HttpService = game:GetService("HttpService")

require(script.Parent.chatTypes)
local PickedTextFileAttachment = {}

function PickedTextFileAttachment.create(p: string, text: string, mimeType: string)
	return {
		type = "resource",
		resource = {
			uri = `picked-file:{HttpService:GenerateGUID(false)}/{p}`,
			text = text,
			mimeType = mimeType
		}
	}
end

function PickedTextFileAttachment.getFileName(p)
	if p.type == "resource" and string.sub(p.resource.uri, 1, 12) == "picked-file:" then
		return string.match(p.resource.uri, "^[^/]*/(.+)$")
	end

	return nil
end

return PickedTextFileAttachment
