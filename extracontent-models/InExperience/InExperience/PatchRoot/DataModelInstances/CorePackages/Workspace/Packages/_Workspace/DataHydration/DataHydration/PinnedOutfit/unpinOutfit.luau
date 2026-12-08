local parent = script:FindFirstAncestor("DataHydration").Parent

local Http = require(parent.Http)
local HttpClient = require(parent.HttpClient)

local function decodeNothing(): nil
	return nil
end

local function unpinOutfit(universeId: string, outfitId: string, options)
	local v = options or {}
	local v2 = string.gsub(v.baseUrl or Http.Url.AVATAR_URL, "/$", "")
	local fetched = HttpClient.fetch({
		network = v.network,
		method = "DELETE",
		url = `{v2}/v4/outfits/pin`,
		body = { universeId = universeId, outfitId = outfitId },
		analyticsKey = "avatar.pinned-outfit.unpin",
		decode = decodeNothing
	})

	return HttpClient.asPromise(fetched)
end

return unpinOutfit
