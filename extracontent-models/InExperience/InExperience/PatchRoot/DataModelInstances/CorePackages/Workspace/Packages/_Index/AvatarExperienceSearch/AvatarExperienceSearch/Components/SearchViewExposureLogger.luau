local parent = script:FindFirstAncestor("AvatarExperienceSearch").Parent

local React = require(parent.React)
local ExperimentLayers = require(parent.ExperimentLayers)
local AppUserLayers = ExperimentLayers.AppUserLayers
local IxpServiceWrapper = require(parent.IxpServiceWrapper)
local IXPServiceWrapper = IxpServiceWrapper.IXPServiceWrapper

local AvatarExperienceFlags = require(parent.AvatarExperienceFlags)
local FFlagBasedExposureLoggingCatalogPage = AvatarExperienceFlags.FFlagBasedExposureLoggingCatalogPage

local function SearchViewExposureLogger(): nil
	React.useEffect(function()
		if FFlagBasedExposureLoggingCatalogPage then
			IXPServiceWrapper:LogFlagLinkedUserLayerExposure(AppUserLayers.AvatarExperienceUASearchView)
		end
	end, {})

	return nil
end

return SearchViewExposureLogger
