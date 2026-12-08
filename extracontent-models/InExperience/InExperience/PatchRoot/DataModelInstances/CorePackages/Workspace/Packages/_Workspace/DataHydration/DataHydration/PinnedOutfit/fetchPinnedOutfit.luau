local parent = script:FindFirstAncestor("DataHydration").Parent

local Http = require(parent.Http)
local HttpClient = require(parent.HttpClient)

require(script.Parent.PinnedOutfitStoreTypes)

local function parsePinnedOutfitResponse(p)
	if typeof(p) ~= "table" then
		error("PinnedOutfit: the pinned outfit response isn't an object")
	end

	local pinned_outfit = p.pinned_outfit

	if pinned_outfit == nil then
		return { outfitId = nil }
	end

	local outfitModel

	if typeof(pinned_outfit) == "table" then
		outfitModel = pinned_outfit.outfitModel
	end

	local id

	if typeof(outfitModel) == "table" then
		id = outfitModel.id
	end

	if id == nil or id == "" then
		error("PinnedOutfit: the pinned outfit response has no outfit id")
	end

	return { outfitId = tostring(id) }
end

local function fetchPinnedOutfit(p: string, options)
	local v = options or {}
	local v2 = string.gsub(v.baseUrl or Http.Url.AVATAR_URL, "/$", "")
	local fetched = HttpClient.fetch({
		network = v.network,
		method = "GET",
		url = `{v2}/v4/outfits/pinned-outfit?universeId={p}`,
		analyticsKey = "avatar.pinned-outfit.get",
		decode = parsePinnedOutfitResponse
	})

	return HttpClient.asPromise(fetched)
end

return fetchPinnedOutfit
