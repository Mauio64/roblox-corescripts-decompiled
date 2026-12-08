local FFlagPioneerLeaveLogsOut = require("@game/CorePackages/Workspace/Packages/_Workspace/SharedFlags/SharedFlags/FFlagPioneerLeaveLogsOut")
local FFlagPioneerLeaveOnInExpFaeDownAge = require("@game/CorePackages/Workspace/Packages/_Workspace/SharedFlags/SharedFlags/FFlagPioneerLeaveOnInExpFaeDownAge")
local FFlagPioneerBlockedViewForIneligibleUsers = require("@game/CorePackages/Workspace/Packages/_Workspace/SharedFlags/SharedFlags/FFlagPioneerBlockedViewForIneligibleUsers")
local FFlagEnablePioneerAgeRestrictedInterstitial = require("@game/CorePackages/Workspace/Packages/_Workspace/SharedFlags/SharedFlags/FFlagEnablePioneerAgeRestrictedInterstitial")
local FFlagPioneerPreLaunchPlayabilityCheck = require("@game/CorePackages/Workspace/Packages/_Workspace/SharedFlags/SharedFlags/FFlagPioneerPreLaunchPlayabilityCheck")
local FFlagPioneerRejoinAfterLeave = require("@game/CorePackages/Workspace/Packages/_Workspace/SharedFlags/SharedFlags/FFlagPioneerRejoinAfterLeave")

local GetFFlagInExperienceContainerScreenSizeReducer = require("@game/CorePackages/Workspace/Packages/_Workspace/SharedFlags/SharedFlags/GetFFlagInExperienceContainerScreenSizeReducer")
local GetFFlagMoveAmpUpsellOffNavigateDown = require("@game/CorePackages/Workspace/Packages/_Workspace/SharedFlags/SharedFlags/GetFFlagMoveAmpUpsellOffNavigateDown")

return game:DefineFastFlag("PioneerDeferPlayabilityDenialsToJoin", false)
	and FFlagPioneerPreLaunchPlayabilityCheck
	and FFlagPioneerRejoinAfterLeave
	and FFlagPioneerLeaveLogsOut
	and FFlagPioneerLeaveOnInExpFaeDownAge
	and FFlagPioneerBlockedViewForIneligibleUsers
	and FFlagEnablePioneerAgeRestrictedInterstitial
	and GetFFlagInExperienceContainerScreenSizeReducer()
	and GetFFlagMoveAmpUpsellOffNavigateDown()
