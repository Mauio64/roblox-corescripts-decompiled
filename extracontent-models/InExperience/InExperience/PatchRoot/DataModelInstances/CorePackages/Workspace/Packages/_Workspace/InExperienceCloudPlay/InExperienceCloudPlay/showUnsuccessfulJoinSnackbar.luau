local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local parent = InExperienceCloudPlay.Parent

local Foundation = require(parent.Foundation)
require(parent.InExperienceLocales)
local TransientUIOverlay = require(parent.TransientUIOverlay)
local CloudPlayTelemetry = require(InExperienceCloudPlay.CloudPlayTelemetry)
local DefaultLoadingScreen = require(InExperienceCloudPlay.DefaultLoadingScreen)
local UnsuccessfulJoin = require(InExperienceCloudPlay.UnsuccessfulJoin)

local defineFastInt = game:DefineFastInt("CloudPlayUnsuccessfulJoinSnackbarSeconds", 7)

local function showUnsuccessfulJoinSnackbar(object)
	local v, v2 = UnsuccessfulJoin.consumeUnsuccessfulJoin()

	if not v then
		return
	end

	local function show()
		TransientUIOverlay.displaySnackbar(
			{
				kind = "snackbar",
				title = object:Format("Feature.CloudClient.Label.CloudPlayJoinFailed"),
				icon = Foundation.Enums.IconName.TriangleExclamation
			},
			defineFastInt
		)

		CloudPlayTelemetry.logUnsuccessfulJoinSnackbarShown(v2, "connection_failure")
	end

	if DefaultLoadingScreen.isRemoved() then
		show()
		return
	end

	local v3 = nil
	v3 = DefaultLoadingScreen.subscribeRemoved(function()
		v3()
		show()
	end)
end

return showUnsuccessfulJoinSnackbar
