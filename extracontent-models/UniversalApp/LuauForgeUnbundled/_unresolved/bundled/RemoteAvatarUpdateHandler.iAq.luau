local module = require("@luauforge/bundled/iAr")
local module2 = require("@luauforge/bundled/iAt")

local defineFastFlag = game:DefineFastFlag("AXUpdateAvatarOnGameLeave", false)

local function RemoteAvatarUpdateHandler(p2)
	module(p2.onUpdated)

	if defineFastFlag then
		module2(p2.onUpdated)
	end
end

return RemoteAvatarUpdateHandler
