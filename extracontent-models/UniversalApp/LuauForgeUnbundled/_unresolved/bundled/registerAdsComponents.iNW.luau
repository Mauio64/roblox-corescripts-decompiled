local module = require("@luauforge/bundled/iNM")
local getSduiComponentRegistry = module.getSduiComponentRegistry
local sduiComponentType = module.SduiComponentType

local fFlagLuaAppSduiSponsoredOneByTwoTile = require("@luauforge/bundled/iNN").FFlagLuaAppSduiSponsoredOneByTwoTile
local fFlagLuaAppSduiSponsoredTwoByOneTile = require("@luauforge/bundled/iNN").FFlagLuaAppSduiSponsoredTwoByOneTile
local fFlagSduiPlayWithRewardRefactor = require("@luauforge/bundled/iNN").FFlagSduiPlayWithRewardRefactor

local function registerAdsComponents()
	local v5 = {
		[sduiComponentType.SponsoredOneByTwoTile] = fFlagLuaAppSduiSponsoredOneByTwoTile and {
			getLazyComponent = function()
				return require("@luauforge/bundled/iNX")
			end
		} or nil,
		[sduiComponentType.SponsoredTwoByOneTile] = fFlagLuaAppSduiSponsoredTwoByOneTile and {
			getLazyComponent = function()
				return require("@luauforge/bundled/iOe")
			end
		} or nil,
		[sduiComponentType.PlayWithReward] = fFlagSduiPlayWithRewardRefactor and {
			getLazyComponent = function()
				return require("@luauforge/bundled/iOh")
			end
		} or nil
	}

	getSduiComponentRegistry().registerComponentDefinitions(v5)
end

return registerAdsComponents
