local axPrefetchMarketplaceIXP = require("@luauforge/bundled/hqv").AXPrefetchMarketplaceIXP
local module = require("@luauforge/bundled/eho")
local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector
local module2 = require("@luauforge/bundled/iJp")

require("@luauforge/bundled/eaM")

local fFlagAXFixPrefetchMarketplaceStartupCrash = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXFixPrefetchMarketplaceStartupCrash

local defineFastFlag = game:DefineFastFlag("AXDebugForceIsRecentMarketplaceEnabled", false)

local function selectIsRecentMarketplaceUser(p2)
	if defineFastFlag then
		return true
	end

	if
		fFlagAXFixPrefetchMarketplaceStartupCrash
		and not (p2.AvatarExperience and p2.AvatarExperience.Catalog and p2.AvatarExperience.Catalog.Metadata)
	then
		return false
	end

	return p2.AvatarExperience.Catalog.Metadata.isRecentMarketplaceUser
end

local function useIsInMarketplacePrefetchCohort(): boolean
	local v5

	if axPrefetchMarketplaceIXP.isEnabled() then
		v5 = module.readTestVariable(axPrefetchMarketplaceIXP.EnabledForUser)
	end

	local v6 = module2()
	local v7 = useSelector(selectIsRecentMarketplaceUser)

	if v5 and v7 and v6 then
		return true
	end

	return false
end

return useIsInMarketplacePrefetchCohort
