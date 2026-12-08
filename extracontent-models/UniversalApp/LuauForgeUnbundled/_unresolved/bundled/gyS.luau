local pendingCaptureToastAction = require("@game/CorePackages/Workspace/Packages/_Workspace/CapturesInExperience/CapturesInExperience/Utils/pendingCaptureToastAction")
local module2 = require("@luauforge/bundled/gyU")
local module3 = require("@luauforge/bundled/gzd")
require("@luauforge/bundled/gzk")
local module4 = require("@luauforge/bundled/gzp")

return {
	create = module2.create,
	createRequests = module3.create,
	consumeCompletedSignIn = pendingCaptureToastAction.consume,
	isDesktopBrowserSignInEnabled = require("@luauforge/bundled/gzq"),
	LinkCandidate = {
		Config = require("@luauforge/bundled/gzs"),
		ErrorCodes = require("@luauforge/bundled/gzl"),
		fetchAccountSummaries = require("@luauforge/bundled/gzt"),
		FlowReducer = module4
	},
	Flags = {
		FFlagGoogleAppleSsoDesktop = require("@luauforge/bundled/gzr"),
		FFlagLuaAppSsoAccessCheckBeforeRoute = require("@luauforge/bundled/gyY"),
		FFlagLuaAppSsoLinkCandidate = require("@luauforge/bundled/gyZ"),
		FFlagExternalIdentityEppPasskeyRequired = require("@luauforge/bundled/gzb"),
		FFlagExternalIdentityAccessChallengeSupport = require("@luauforge/bundled/gzc")
	}
}
