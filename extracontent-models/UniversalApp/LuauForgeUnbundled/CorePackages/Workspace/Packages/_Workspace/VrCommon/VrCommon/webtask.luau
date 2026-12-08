local WebTaskPage = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/VrCommon/webtask/WebTaskPage")
local module2 = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/VrCommon/webtask/isAvailable")
local module3 = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/VrCommon/webtask/openWebTask")

return {
	Page = { AccountInfo = WebTaskPage.AccountInfo },
	isAvailable = module2,
	openWebTask = function(p2, p3)
		return module3(p2, p3)
	end
}
