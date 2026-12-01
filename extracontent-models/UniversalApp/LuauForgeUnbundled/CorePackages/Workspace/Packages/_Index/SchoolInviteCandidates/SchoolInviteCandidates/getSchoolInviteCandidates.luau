local HttpClient = require("@game/CorePackages/Workspace/Packages/_Workspace/SchoolInviteCandidates/HttpClient")
local urlBase = require("@game/CorePackages/Workspace/Packages/_Workspace/SchoolInviteCandidates/UrlBuilder").UrlBase

require("@game/CorePackages/Workspace/Packages/_Index/SchoolInviteCandidates/SchoolInviteCandidates/Types")

local formatted = `{urlBase.APIS}/school-verification-api/v1/school-verification/invite-candidates`

local function getSchoolInviteCandidates(p2)
	local fetched = HttpClient.fetch({
		method = "GET",
		url = formatted,
		analyticsKey = "school-verification.get-invite-candidates",
		network = p2,
		decode = function(p3)
			if type(p3) ~= "table" then
				error("invite-candidates response is not an object")
			end

			local result = {}

			for k, v5 in p3.data do
				table.insert(result, {
					userId = tostring(v5.userId),
					invited = v5.invited
				})
			end

			return result
		end
	})

	return HttpClient.asPromise(fetched)
end

return getSchoolInviteCandidates
