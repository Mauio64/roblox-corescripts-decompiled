local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local Http = require(parent.Http)
local HttpClient = require(parent.HttpClient)

require(AvatarWorkshop.Utils.createOutfitRequestFromAvatarState)

local formatted = `{Http.Url.AVATAR_URL}v4/outfits/create`

local function decodeOutfitId(p)
	local id

	if p then
		id = p.id
	end

	return if typeof(id) == "number" then id else nil
end

local function postCreateOutfit(body, network)
	return HttpClient.asPromise(HttpClient.fetch({
		network = network,
		method = "POST",
		url = formatted,
		body = body,
		legacy = true,
		decode = decodeOutfitId,
		analyticsKey = "avatar.outfits.create.post",
		retry = false
	}))
end

return postCreateOutfit
