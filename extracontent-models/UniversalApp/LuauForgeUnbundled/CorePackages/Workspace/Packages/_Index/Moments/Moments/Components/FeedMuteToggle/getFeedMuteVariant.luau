local fFlagEnableArgus = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SharedFlags").FFlagEnableArgus
local FStringMomentsFeedMuteVariant = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FStringMomentsFeedMuteVariant")

local v5 = { PlayButton = "PlayButton", UnderMore = "UnderMore" }

local function getFeedMuteVariant()
	if fFlagEnableArgus then
		return v5[FStringMomentsFeedMuteVariant]
	end

	return nil
end

return getFeedMuteVariant
