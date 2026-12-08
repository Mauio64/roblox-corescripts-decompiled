local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local DataHydration = require(parent.DataHydration)
local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)

require(AvatarWorkshop.PreBuildFilters.PreBuildFilterTypes)
local createAvatarSettingsFilter = require(AvatarWorkshop.PreBuildFilters.AvatarSettings.createAvatarSettingsFilter)

local createExperienceAvatarSupportFilter = require(AvatarWorkshop.PreBuildFilters.ExperienceAvatarSupport.createExperienceAvatarSupportFilter)
local getExperienceAvatarSupportStore = require(AvatarWorkshop.Stores.Getters.getExperienceAvatarSupportStore)
local getInExperienceAvatarSettings = require(AvatarWorkshop.Utils.ExperienceAvatarSettings.getInExperienceAvatarSettings)

require(AvatarWorkshop.Components.AvatarPreview.useAvatarPreviewViewModel)

local DataStatus = DataHydration.DataStatus
local useSignalState = SignalsReact.useSignalState

local function readInExperienceAvatarSettings()
	return getInExperienceAvatarSettings()
end

local function useInGameAvatarPreviewViewModel(data)
	local v = React.useState(readInExperienceAvatarSettings)
	local v2 = useSignalState(getExperienceAvatarSupportStore)
	local support = v2.getSupport()
	local v3 = useSignalState(support.status)
	local v4 = useSignalState(support.data)
	local forcedRigType

	if v4 then
		forcedRigType = v4.forcedRigType
	else
		forcedRigType = nil
	end

	React.useEffect(function()
		v2.fetch()
	end, { v2 })

	local v5 = React.useMemo(function()
		return createExperienceAvatarSupportFilter(forcedRigType)
	end, { forcedRigType })

	local v6 = React.useMemo(function()
		return createAvatarSettingsFilter(v)
	end, { v })

	local preBuildFilters = data.preBuildFilters
	local preBuildFilters2 = React.useMemo(function()
		local selected = not preBuildFilters and {} or table.clone(preBuildFilters)

		table.insert(selected, v5)
		table.insert(selected, v6)
		return selected
	end, { preBuildFilters, v5, v6 })

	return {
		previewProps = (v3 == DataStatus.Ready or v3 == DataStatus.Failed) and {
			avatarState = data.avatarState,
			preBuildFilters = preBuildFilters2,
			LayoutOrder = data.LayoutOrder
		} or nil,
		LayoutOrder = data.LayoutOrder
	}
end

return useInGameAvatarPreviewViewModel
