local parent = script:FindFirstAncestor("DataHydration").Parent

local Http = require(parent.Http)
local HttpClient = require(parent.HttpClient)

require(script.Parent.AvatarInventoryStoreTypes)

local function parseCurrentAvatarResponse(data)
	if typeof(data) ~= "table" then
		error("AvatarInventory: the current avatar response isn't an object")
	end

	return {
		playerAvatarType = data.playerAvatarType or "R15",
		bodyColor3s = data.bodyColor3s or {},
		scales = data.scales or {},
		assets = data.assets or {},
		emotes = data.emotes or {}
	}
end

local function fetchCurrentAvatar(options)
	local v = options or {}
	local v2 = string.gsub(v.baseUrl or Http.Url.AVATAR_URL, "/$", "")
	local fetched = HttpClient.fetch({
		network = v.network,
		method = "GET",
		url = `{v2}/v2/avatar/avatar`,
		analyticsKey = "avatar.avatar.get",
		decode = parseCurrentAvatarResponse
	})

	return HttpClient.asPromise(fetched)
end

return fetchCurrentAvatar
