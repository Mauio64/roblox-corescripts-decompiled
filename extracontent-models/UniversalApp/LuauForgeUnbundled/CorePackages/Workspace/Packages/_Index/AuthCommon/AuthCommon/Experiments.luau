local module = require("@game/CorePackages/Workspace/Packages/_Index/AuthCommon/AuthCommon/Experiments/useAuthEntryVariant")
return {
	AuthEntryIxpGate = require("@game/CorePackages/Workspace/Packages/_Index/AuthCommon/AuthCommon/Experiments/AuthEntryIxpGate"),
	enrolledInLuafiedRecoveryExperiment = require("@game/CorePackages/Workspace/Packages/_Index/AuthCommon/AuthCommon/Experiments/enrolledInLuafiedRecoveryExperiment"),
	AuthEntryVariant = module.AuthEntryVariant,
	resolveAuthEntryVariant = module.resolveAuthEntryVariant,
	useAuthEntryVariant = module.useAuthEntryVariant
}
