local HttpClient = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/HttpClient")
local urlBase = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/UrlBuilder").UrlBase

require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/ExperienceGuidelines/ExperienceGuidelinesStoreTypes")

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

return {
	fetchBatchRatingDisplay = function(items, options)
		local v5 = options or {}
		return asPromise((fetch({
			network = v5.network,
			method = "POST",
			url = (v5.baseUrl or urlBase.APIS) .. "/experience-guidelines-service/v2beta1/batch-rating-display",
			body = { universeIds = items },
			analyticsKey = "experience-guidelines.rating-display.batch-get",
			decode = function(p2)
				local result = {}

				for k, item in items do
					result[tostring(item)] = {}
				end

				for k, v6 in p2.displayRating or {} do
					local universeId = tostring((tonumber(v6.universeId)))

					if result[universeId] ~= nil then
						result[universeId] = { displayRating = v6 }
					end
				end

				return result
			end
		})))
	end
}
