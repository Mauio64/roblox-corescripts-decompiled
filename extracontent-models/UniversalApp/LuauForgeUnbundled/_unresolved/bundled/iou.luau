local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local module = require("@luauforge/bundled/iov")
local module2 = require("@luauforge/bundled/iox")
local module3 = require("@luauforge/bundled/ioz")
local module4 = require("@luauforge/bundled/ioA")
local module5 = require("@luauforge/bundled/ioB")

return Rodux.combineReducers({
	TencentAuthInfo = module,
	TencentNotice = module2,
	TencentNoticeReadStatus = module3,
	MSDKAuth = module4,
	SignUp = module5
})
