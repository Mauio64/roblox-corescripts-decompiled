local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarSwitcher/React")
local appUserLayers = require("@luauforge/bundled/hgy").AppUserLayers
local ixpServiceWrapper = require("@luauforge/bundled/hgz").IXPServiceWrapper

local function FavoritePillExposureLogger(): nil
	React.useEffect(function()
		ixpServiceWrapper:LogFlagLinkedUserLayerExposure(appUserLayers.AvatarMarketplaceItemDetailsPage)
	end, {})

	return nil
end

return FavoritePillExposureLogger
