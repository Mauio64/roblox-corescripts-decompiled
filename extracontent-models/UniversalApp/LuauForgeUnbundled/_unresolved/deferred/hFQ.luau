local module = require("@luauforge/deferred/hFR")
local module2 = require("@luauforge/deferred/hFS")

return function(callback)
	return {
		fetchChatSettings = function(p2)
			return callback(module()):andThen(function(p3) end)
		end,
		navigateIntoChat = function(p2)
			callback(module2(p2))
		end
	}
end
