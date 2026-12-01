local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local module = require("@luauforge/bundled/ieP")
local module2 = require("@luauforge/bundled/ieR")
local module3 = require("@luauforge/bundled/ieT")
local module4 = require("@luauforge/bundled/ieU")
local module5 = require("@luauforge/bundled/ieV")

return Rodux.combineReducers({
	TencentAuthInfo = module,
	TencentNotice = module2,
	TencentNoticeReadStatus = module3,
	MSDKAuth = module4,
	SignUp = module5
})
