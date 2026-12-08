require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local PublishBottomSheetContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/PublishSheet/PublishBottomSheetContainer")
local VersionHistoryContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/VersionHistory/VersionHistoryContainer")
local BuildOverflowMenuScreens = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/BuildPillMenu/BuildOverflowMenuScreens")
local GameInfoUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/GameInfoUtils")
local FFlagBuildExperiencePageImpressions = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperiencePageImpressions")
local FFlagBuildExperienceClickEventIds = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceClickEventIds")
local FFlagBuildPublishSheetReturnOnBack = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildPublishSheetReturnOnBack")
local useBuildPageImpression = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/useBuildPageImpression")

local screens = BuildOverflowMenuScreens.Screens

local function resolvePlaceId(p2, p3)
	if p2.placeId ~= nil then
		return p2.placeId
	end

	if GameInfoUtils.isGameInfoReady(p3) then
		return (tonumber(p3.rootPlaceId))
	end

	return nil
end

local function PublishSheetController(props)
	local state, setState = React.useState(false)
	local navigateToSubPage = props.navigateToSubPage
	local onClose = props.onClose
	local target = props.target

	local v5 = GameInfoUtils.useGameInfo(target.universeId)
	local v6

	if target.placeId == nil then
		v6 = if GameInfoUtils.isGameInfoReady(v5) then tonumber(v5.rootPlaceId) else nil
	else
		v6 = target.placeId
	end

	local v7 = React.useMemo(function()
		return {
			universeId = target.universeId,
			placeId = v6,
			sessionId = target.sessionId,
			experienceName = target.experienceName,
			gameIcon = target.gameIcon,
			isNewGameTarget = target.isNewGameTarget
		}
	end, {
		target.universeId,
		v6,
		target.sessionId,
		target.experienceName,
		target.gameIcon,
		target.isNewGameTarget
	})

	if FFlagBuildExperiencePageImpressions then
		useBuildPageImpression("publish", v7, props.isOpen)
		useBuildPageImpression("version-history", v7, state and v6 ~= nil)
	end

	local titleDescriptionReady = GameInfoUtils.isTitleDescriptionReady(v5)
	local v8 = React.useCallback(function()
		if not titleDescriptionReady then
			return
		end

		if not FFlagBuildPublishSheetReturnOnBack then
			onClose()
		end

		navigateToSubPage(screens.BuildTitleDescription, v7)
	end, { onClose, navigateToSubPage, titleDescriptionReady, v7 })

	local v9 = React.useCallback(function()
		if not FFlagBuildPublishSheetReturnOnBack then
			onClose()
		end

		navigateToSubPage(screens.BuildMediaSelection, v7)
	end, { onClose, navigateToSubPage, v7 })

	local v10 = React.useCallback(function()
		if v6 == nil then
			return
		end

		if not FFlagBuildPublishSheetReturnOnBack then
			onClose()
		end

		navigateToSubPage(screens.BuildVersionTitleDescription, v7)
	end, { onClose, navigateToSubPage, v6, v7 })

	local v11 = React.useCallback(function()
		if v6 == nil then
			return
		end

		if not FFlagBuildPublishSheetReturnOnBack then
			onClose()
		end

		setState(true)
	end, { onClose, v6 })

	local v12 = React.useCallback(function()
		setState(false)
	end, {})

	local v13 = if FFlagBuildPublishSheetReturnOnBack then props.isOpen and not (props.isCovered or state) else props.isOpen

	local createElement = React.createElement
	local fragment = React.Fragment

	local v16 = if v13 then React.createElement(PublishBottomSheetContainer, {
		isOpen = true,
		target = v7,
		gameInfo = v5,
		onClose = onClose,
		onOpenTitleDescriptionPage = v8,
		onOpenMediaSelectionPage = v9,
		onOpenVersionTitleDescriptionPage = v10,
		onOpenVersionHistory = v11,
		showPreviewButton = props.showPreviewButton
	}) else nil
	local v17

	if state and v6 ~= nil then
		local createElement2 = React.createElement
		local v20 = if FFlagBuildExperienceClickEventIds then target.universeId else nil
		local v19 = {
			universeId = v20,
			placeId = v6,
			sessionId = 0,
			isOpen = true,
			onClose = 0,
			onOpenPublish = 0,
			testId = "build-publish-version-history"
		}

		local v21 = if FFlagBuildExperienceClickEventIds then target.sessionId else nil
		v19.sessionId = v21

		v19.onClose = v12

		if not FFlagBuildPublishSheetReturnOnBack then
			v12 = nil
		end

		v19.onOpenPublish = v12
		v17 = createElement2(VersionHistoryContainer, v19)
	end

	return createElement(fragment, nil, { PublishSheet = v16, VersionHistory = v17 })
end

return PublishSheetController
