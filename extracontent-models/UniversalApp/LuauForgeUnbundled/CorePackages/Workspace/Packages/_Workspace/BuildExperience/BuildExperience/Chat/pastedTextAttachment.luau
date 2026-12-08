local HttpService = game:GetService("HttpService")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")

return {
	create = function(p2)
		return {
			type = "resource",
			resource = {
				uri = "pasted-text:" .. HttpService:GenerateGUID(false),
				text = p2,
				mimeType = "text/plain"
			}
		}
	end,
	getPastedText = function(p2)
		if p2.type == "resource" and string.sub(p2.resource.uri, 1, 12) == "pasted-text:" then
			return p2.resource.text
		end

		return nil
	end,
	hasPastedText = function(items): boolean
		for k, item in items do
			local v5

			if item.type == "resource" and string.sub(item.resource.uri, 1, 12) == "pasted-text:" then
				v5 = item.resource.text
			end

			if v5 ~= nil then
				return true
			end
		end

		return false
	end
}
