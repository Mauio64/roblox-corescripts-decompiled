local parent = script:FindFirstAncestor("DataHydration").Parent

local HttpClient = require(parent.HttpClient)
local UrlBuilder = require(parent.UrlBuilder)
local UrlBase = UrlBuilder.UrlBase

require(script.Parent.ExperienceGuidelinesStoreTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

return {
	fetchBatchRatingDisplay = function(universeIds, options)
		local v = options or {}
		return asPromise((fetch({
			network = v.network,
			method = "POST",
			url = (v.baseUrl or UrlBase.APIS) .. "/experience-guidelines-service/v2beta1/batch-rating-display",
			body = { universeIds = universeIds },
			analyticsKey = "experience-guidelines.rating-display.batch-get",
			decode = function(p)
				local result = {}

				for _, item in universeIds do
					result[tostring(item)] = {}
				end

				for _, displayRating in p.displayRating or {} do
					local universeId = tostring((tonumber(displayRating.universeId)))

					if result[universeId] ~= nil then
						result[universeId] = { displayRating = displayRating }
					end
				end

				return result
			end
		})))
	end
}
