local pendingCaptureToastAction = require("@game/CorePackages/Workspace/Packages/_Workspace/CapturesInExperience/CapturesInExperience/Utils/pendingCaptureToastAction")
local module2 = require("@luauforge/bundled/grS")
local module3 = require("@luauforge/bundled/grX")

return {
	create = module2.create,
	createRequests = module3.create,
	consumeCompletedSignIn = pendingCaptureToastAction.consume,
	isDesktopBrowserSignInEnabled = require("@luauforge/bundled/gsc"),
	Flags = {
		FFlagGoogleAppleSsoDesktop = require("@luauforge/bundled/gsd"),
		FFlagLuaAppSsoAccessCheckBeforeRoute = require("@luauforge/bundled/grW")
	}
}
