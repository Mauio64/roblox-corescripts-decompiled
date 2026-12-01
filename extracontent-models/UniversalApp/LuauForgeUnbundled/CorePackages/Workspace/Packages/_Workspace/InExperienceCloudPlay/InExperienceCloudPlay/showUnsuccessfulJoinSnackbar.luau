local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/Foundation")
require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/InExperienceLocales")
local TransientUIOverlay = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/TransientUIOverlay")
local CloudPlayTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/InExperienceCloudPlay/CloudPlayTelemetry")
local DefaultLoadingScreen = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/InExperienceCloudPlay/DefaultLoadingScreen")
local UnsuccessfulJoin = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/InExperienceCloudPlay/UnsuccessfulJoin")

local defineFastInt = game:DefineFastInt("CloudPlayUnsuccessfulJoinSnackbarSeconds", 7)

local function showUnsuccessfulJoinSnackbar(object)
	local v5, v6 = UnsuccessfulJoin.consumeUnsuccessfulJoin()

	if not v5 then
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

		CloudPlayTelemetry.logUnsuccessfulJoinSnackbarShown(v6, "connection_failure")
	end

	if DefaultLoadingScreen.isRemoved() then
		show()
		return
	end

	local v7 = nil
	v7 = DefaultLoadingScreen.subscribeRemoved(function()
		v7()
		show()
	end)
end

return showUnsuccessfulJoinSnackbar
