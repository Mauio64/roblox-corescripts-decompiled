local module = require("@luauforge/bundled/gvx")
local statusCodes = require("@game/CorePackages/Workspace/Packages/Http").StatusCodes

local module2 = require("@luauforge/bundled/iFh")
local module3 = require("@luauforge/bundled/iFi")

local instance = module.Instance

function LUAUWEAVE_MODULE_GLOBALS_iHQ_createAppHttpStoreWrapper(object, p2, p3)
	return instance._create({
		[statusCodes.UNAUTHORIZED] = function(p4)
			object:dispatch(module3(p2, p4))
		end,
		[statusCodes.FORBIDDEN] = function(p4)
			object:dispatch(module2(p2, p3, p4.config.Url))
		end
	})
end

return LUAUWEAVE_MODULE_GLOBALS_iHQ_createAppHttpStoreWrapper
