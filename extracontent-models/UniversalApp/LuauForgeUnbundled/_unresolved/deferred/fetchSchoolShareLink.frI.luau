local module = require("@luauforge/deferred/eCY")

local module2 = require("@luauforge/deferred/eDa")

local function fetchSchoolShareLink(p2)
	local fetched = module.fetch({
		method = "POST",
		url = module2.shareLink,
		analyticsKey = "school-verification.create-share-link",
		body = { rewardType = "earlyBirdBackpack", surface = p2 },
		decode = function(p3)
			if typeof(p3) == "table" and typeof(p3.shareLink) == "string" then
				return p3.shareLink
			end

			return nil
		end
	})

	local v5, v6 = module.asPromise(fetched):await()

	if v5 and v6 ~= nil then
		return v6
	end

	return nil
end

return fetchSchoolShareLink
