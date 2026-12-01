local parent = script.Parent.Parent

return {
	AppCommonLib = require(parent.AppCommonLib),
	ArgCheck = require(parent.ArgCheck),
	AuthenticationStatus = require(parent.AuthenticationStatus),
	CentralOverlay = require(parent.CentralOverlay),
	Cryo = require(parent.Cryo),
	FitFrame = require(parent.FitFrame),
	Http = require(parent.Http),
	Localization = require(parent.Localization),
	Loggers = require(parent.Loggers),
	NavigationRodux = require(parent.NavigationRodux),
	React = require(parent.React),
	Roact = require(parent.Roact),
	RoactRodux = require(parent.RoactRodux),
	RoactServices = require(parent.RoactServices),
	RoactServiceTags = require(parent.RoactServiceTags),
	RoactUtils = require(parent.RoactUtils),
	RobloxAppAssets = require(parent.RobloxAppAssets),
	RobloxAppEnums = require(parent.RobloxAppEnums),
	RobloxAppHooks = require(parent.RobloxAppHooks),
	SharedFlags = require(parent.SharedFlags),
	t = require(parent.t),
	UIBlox = require(parent.UIBlox),
	Foundation = require(parent.Foundation),
	UniversalAppPolicy = require(parent.UniversalAppPolicy),
	Dash = require(parent.Dash)
}
