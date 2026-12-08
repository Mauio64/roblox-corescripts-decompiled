local authConsoleLayoutTokenMapper = require("@game/CorePackages/Workspace/Packages/AuthCommon").DesignTokenMappers.authConsoleLayoutTokenMapper
local abuseReportingTokenMapper

if require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagEnableAbuseReport10ft() then
	abuseReportingTokenMapper = require("@luauforge/bundled/iel").abuseReportingTokenMapper
end

local experienceDetailsTokenMapper = require("@luauforge/bundled/dDf").Modules.LuaApp.DesignTokenMappers.experienceDetailsTokenMapper
local multiPageSignupTokenMapper, activationFrameworkTokenMapper

if require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagEnableMultiPageSignup() then
	multiPageSignupTokenMapper = require("@luauforge/bundled/igB").Components.MultiPageSignupTokenMapper

	activationFrameworkTokenMapper = require("@luauforge/bundled/iAM").Components.ActivationFrameworkTokenMapper
end

return {
	App = require("@luauforge/bundled/iAN"),
	HomeOmniFeed = require("@luauforge/bundled/iAO"),
	Search = require("@luauforge/bundled/iAP"),
	SeeAll = require("@luauforge/bundled/iAQ"),
	ExperienceDetails = experienceDetailsTokenMapper,
	AuthConsoleLayout = authConsoleLayoutTokenMapper,
	LoginView = require("@luauforge/bundled/iAR"),
	SignUpView = require("@luauforge/bundled/iAS"),
	AuthCompliance = require("@luauforge/bundled/iAT"),
	LandingPage = require("@luauforge/bundled/iAU"),
	Layout = require("@luauforge/bundled/iAV"),
	AbuseReporting = abuseReportingTokenMapper,
	More = require("@luauforge/bundled/iAW"),
	CrossDeviceLogin = require("@luauforge/bundled/iAX"),
	FriendsLanding = require("@luauforge/bundled/iAY"),
	GamepadDisconnect = require("@luauforge/bundled/fQV").Gamepad.GamepadDisconnectTokenMapper,
	Banner = require("@luauforge/bundled/iAZ"),
	MultiPageSignup = multiPageSignupTokenMapper,
	ActivationFramework = activationFrameworkTokenMapper
}
