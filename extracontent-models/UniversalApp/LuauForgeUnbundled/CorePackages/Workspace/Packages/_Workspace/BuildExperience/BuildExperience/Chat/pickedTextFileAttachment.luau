local HttpService = game:GetService("HttpService")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")

return {
	create = function(p2, p3, p4)
		return {
			type = "resource",
			resource = {
				uri = `picked-file:{HttpService:GenerateGUID(false)}/{p2}`,
				text = p3,
				mimeType = p4
			}
		}
	end,
	getFileName = function(p2)
		if p2.type == "resource" and string.sub(p2.resource.uri, 1, 12) == "picked-file:" then
			return string.match(p2.resource.uri, "^[^/]*/(.+)$")
		end

		return nil
	end
}
