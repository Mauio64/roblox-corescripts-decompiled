local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local SharedFlags = require(parent.SharedFlags)
local FFlagEnableArgus = SharedFlags.FFlagEnableArgus
local FStringMomentsFeedMuteVariant = require(Moments.Flags.FStringMomentsFeedMuteVariant)

local v = { PlayButton = "PlayButton", UnderMore = "UnderMore" }

local function getFeedMuteVariant()
	if FFlagEnableArgus then
		return v[FStringMomentsFeedMuteVariant]
	end

	return nil
end

return getFeedMuteVariant
