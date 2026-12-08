local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

local UniversalAppPolicy = require(parent.UniversalAppPolicy)

local useAppPolicy = UniversalAppPolicy.useAppPolicy

local function selectCanUseCustomOutfitNames(p)
	return p.getCustomOutfitNames()
end

local function useCanUseCustomOutfitNames()
	return useAppPolicy(selectCanUseCustomOutfitNames)
end

return useCanUseCustomOutfitNames
