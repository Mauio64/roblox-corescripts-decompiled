local module = require("@luauforge/bundled/fOB")
require("@game/CorePackages/Workspace/Packages/Http")

return function(callback)
	return callback(module.economy.vngPayments.getVngShopUrl(), "GET")
end
