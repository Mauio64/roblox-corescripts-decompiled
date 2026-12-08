local url = require("@luauforge/deferred/gSq").Url

local function GetNoop(callback)
	return callback(url.USER_MODERATION_URL .. "v1/noop", "GET")
end

return GetNoop
