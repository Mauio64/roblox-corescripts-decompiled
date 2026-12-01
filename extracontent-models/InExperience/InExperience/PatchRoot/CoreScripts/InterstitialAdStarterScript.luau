local CorePackages = game:GetService("CorePackages")

local CoreScriptsInitializer = require(CorePackages.Workspace.Packages.CoreScriptsInitializer)
local UIBlox = require(CorePackages.Packages.UIBlox)

UIBlox.init(CoreScriptsInitializer.UIBloxInGameConfig)

local InterstitialAdPlayer = require(CorePackages.Workspace.Packages.InterstitialAdPlayer)

local ad, userId, finished, visibilityChanged, experience, screenOrientationRequested = ...

InterstitialAdPlayer.mount(InterstitialAdPlayer.createEngineHost({
	ad = ad,
	userId = userId,
	experience = experience,
	finished = finished,
	visibilityChanged = visibilityChanged,
	screenOrientationRequested = screenOrientationRequested
}))
