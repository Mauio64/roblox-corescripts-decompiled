local parent = script:FindFirstAncestor("AvatarExperienceSearch").Parent

local Http = require(parent.Http)
require(parent.LuauPolyfill)

local Url = Http.Url

local function normalizeQueries(responseBody)
	if responseBody == nil or responseBody.error ~= nil or type(responseBody.queries) ~= "table" then
		return {}
	end

	local queries = {}

	for _, query in responseBody.queries do
		if type(query) == "string" and query ~= "" then
			table.insert(queries, query)
		end
	end

	return queries
end

local function getTrendingSearchQueries(callback)
	local v, v2 = callback(`{Url.CATALOG_URL}v1/topic/get-topics`, "POST", { postBody = "{}" })

	return v:andThen(function(p)
		return normalizeQueries(p.responseBody)
	end), v2
end

return getTrendingSearchQueries
