local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/React")
local appUserLayers = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/ExperimentLayers").AppUserLayers
local ixpServiceWrapper = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/IxpServiceWrapper").IXPServiceWrapper

local fFlagBasedExposureLoggingCatalogPage = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/AvatarExperienceFlags").FFlagBasedExposureLoggingCatalogPage

local function SearchViewExposureLogger(): nil
	React.useEffect(function()
		if fFlagBasedExposureLoggingCatalogPage then
			ixpServiceWrapper:LogFlagLinkedUserLayerExposure(appUserLayers.AvatarExperienceUASearchView)
		end
	end, {})

	return nil
end

return SearchViewExposureLogger
