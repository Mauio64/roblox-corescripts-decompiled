local module = require("@luauforge/bundled/ipa")
local getSduiComponentRegistry = module.getSduiComponentRegistry
local sduiComponentType = module.SduiComponentType

local fFlagLuaAppSduiSponsoredOneByTwoTile = require("@luauforge/bundled/ipb").FFlagLuaAppSduiSponsoredOneByTwoTile
local fFlagLuaAppSduiSponsoredTwoByOneTile = require("@luauforge/bundled/ipb").FFlagLuaAppSduiSponsoredTwoByOneTile
local fFlagSduiPlayWithRewardRefactor = require("@luauforge/bundled/ipb").FFlagSduiPlayWithRewardRefactor

local function registerAdsComponents()
	local v5 = {
		[sduiComponentType.SponsoredOneByTwoTile] = fFlagLuaAppSduiSponsoredOneByTwoTile and {
			getLazyComponent = function()
				return require("@luauforge/bundled/ipl")
			end
		} or nil,
		[sduiComponentType.SponsoredTwoByOneTile] = fFlagLuaAppSduiSponsoredTwoByOneTile and {
			getLazyComponent = function()
				return require("@luauforge/bundled/ipr")
			end
		} or nil,
		[sduiComponentType.PlayWithReward] = fFlagSduiPlayWithRewardRefactor and {
			getLazyComponent = function()
				return require("@luauforge/bundled/ipu")
			end
		} or nil
	}

	getSduiComponentRegistry().registerComponentDefinitions(v5)
end

return registerAdsComponents
