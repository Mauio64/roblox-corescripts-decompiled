local authConsoleLayoutTokenMapper = require("@game/CorePackages/Workspace/Packages/AuthCommon").DesignTokenMappers.authConsoleLayoutTokenMapper
local abuseReportingTokenMapper

if require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagEnableAbuseReport10ft() then
	abuseReportingTokenMapper = require("@luauforge/bundled/hUN").abuseReportingTokenMapper
end

local experienceDetailsTokenMapper = require("@luauforge/bundled/dAa").Modules.LuaApp.DesignTokenMappers.experienceDetailsTokenMapper
local multiPageSignupTokenMapper, activationFrameworkTokenMapper

if require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagEnableMultiPageSignup() then
	multiPageSignupTokenMapper = require("@luauforge/bundled/hXe").Components.MultiPageSignupTokenMapper

	activationFrameworkTokenMapper = require("@luauforge/bundled/isY").Components.ActivationFrameworkTokenMapper
end

return {
	App = require("@luauforge/bundled/isZ"),
	HomeOmniFeed = require("@luauforge/bundled/ita"),
	Search = require("@luauforge/bundled/itb"),
	SeeAll = require("@luauforge/bundled/itc"),
	ExperienceDetails = experienceDetailsTokenMapper,
	AuthConsoleLayout = authConsoleLayoutTokenMapper,
	LoginView = require("@luauforge/bundled/itd"),
	SignUpView = require("@luauforge/bundled/ite"),
	AuthCompliance = require("@luauforge/bundled/itf"),
	LandingPage = require("@luauforge/bundled/itg"),
	Layout = require("@luauforge/bundled/ith"),
	AbuseReporting = abuseReportingTokenMapper,
	More = require("@luauforge/bundled/iti"),
	CrossDeviceLogin = require("@luauforge/bundled/itj"),
	FriendsLanding = require("@luauforge/bundled/itk"),
	GamepadDisconnect = require("@luauforge/bundled/fLn").Gamepad.GamepadDisconnectTokenMapper,
	Banner = require("@luauforge/bundled/itl"),
	MultiPageSignup = multiPageSignupTokenMapper,
	ActivationFramework = activationFrameworkTokenMapper
}
