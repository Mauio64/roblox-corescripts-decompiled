local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

require(parent.DataHydration.AvatarInventory)
require(AvatarWorkshop.Stores.AvatarStateTypes)
local createAvatarStateFromOutfitDetail = require(AvatarWorkshop.Utils.createAvatarStateFromOutfitDetail)

local v = {}

local function getOutfitAvatarState(p: string, outfitDetail)
	local v2 = v[p]

	if v2 and v2.outfitDetail == outfitDetail then
		return v2.avatarState
	end

	local frozen = table.freeze(createAvatarStateFromOutfitDetail(outfitDetail))
	v[p] = { outfitDetail = outfitDetail, avatarState = frozen }
	return frozen
end

return getOutfitAvatarState
