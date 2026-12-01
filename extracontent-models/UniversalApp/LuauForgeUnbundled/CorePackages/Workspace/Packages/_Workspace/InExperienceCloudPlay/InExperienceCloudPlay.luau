local module = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/InExperienceCloudPlay/CloudPlayTelemetry")
local UnsuccessfulJoin = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/InExperienceCloudPlay/UnsuccessfulJoin")
local module3 = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/InExperienceCloudPlay/showUnsupportedFeatureSnackbar")

return {
	markUnsuccessfulJoin = UnsuccessfulJoin.markUnsuccessfulJoin,
	consumeUnsuccessfulJoin = UnsuccessfulJoin.consumeUnsuccessfulJoin,
	mountCloudPlayUIOverlay = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/InExperienceCloudPlay/mountCloudPlayUIOverlay"),
	getCloudClientService = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceCloudPlay/InExperienceCloudPlay/getCloudClientService"),
	showUnsupportedFeatureSnackbar = module3,
	CloudPlayTelemetry = module
}
