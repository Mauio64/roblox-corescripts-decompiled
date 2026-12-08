local fFlagMigrateSduiButton = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SharedFlags").FFlagMigrateSduiButton
local fFlagMigrateSduiSkeleton = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SharedFlags").FFlagMigrateSduiSkeleton

local v5 = {
	registerFoundationComponents = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiFoundation/System/registerFoundationComponents"),
	SduiButton = 0,
	SduiIcon = 0,
	SduiSkeleton = 0
}

local v6 = if not fFlagMigrateSduiButton then require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiFoundation/Components/SduiButton") else nil
v5.SduiButton = v6

v5.SduiIcon = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiFoundation/Components/SduiIcon")

local v7 = if not fFlagMigrateSduiSkeleton then require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiFoundation/Components/SduiSkeleton") else nil
v5.SduiSkeleton = v7
return v5
