local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local DataHydration = require(parent.DataHydration)
local Localization = require(parent.Localization)
local Navigation = require(parent.Navigation)
local PlaceVersionHistory = require(parent.DataHydration.PlaceVersionHistory)
local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)

local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local launchPlaytestWithLoadingState = require(parent.BuildExperiencePlaytestLaunch.launchPlaytestWithLoadingState)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local GetPlaytestLoadingStore = require(parent.BuildExperiencePlaytestLaunch.GetPlaytestLoadingStore)
local VersionHistoryUtils = require(script.Parent.Parent.VersionHistoryUtils)
require(script.Parent.LatestVersionCardView)
require(BuildExperience.useGamePermissions)
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildExperienceClickEventIds = require(BuildExperience.Flags.FFlagBuildExperienceClickEventIds)
local FFlagBuildPublishSheetReturnOnBack = require(BuildExperience.Flags.FFlagBuildPublishSheetReturnOnBack)

local DataStatus = DataHydration.DataStatus
local useLocalization = Localization.Hooks.useLocalization
local useNavigation = Navigation.useNavigation

local function useLatestVersionCardViewModel(data)
	local placeVersionHistoryStore = PlaceVersionHistory.getPlaceVersionHistoryStore()
	local v = React.useMemo(function()
		return placeVersionHistoryStore.getLiveVersion(data.placeId)
	end, { data.placeId, placeVersionHistoryStore })
	local v2 = SignalsReact.useSignalState(v.data)
	local v3 = SignalsReact.useSignalState(v.status)

	React.useEffect(function()
		placeVersionHistoryStore.fetchLiveVersion(data.placeId)
	end, { data.placeId, placeVersionHistoryStore })

	local v4 = React.useCallback(function(p)
		return GetPlaytestLoadingStore(p).getIsPlaytestLoadingForPlaceId(data.placeId)(p)
	end, { data.placeId })
	local v5 = SignalsReact.useSignalState(v4)

	local v6 = useLocalization({
		playtest = LocalizationStrings.BUILD_MENU_PLAYTEST,
		publish = LocalizationStrings.BUILD_MENU_PUBLISH
	})

	local v7 = useNavigation()

	local onPlaytestActivated = React.useCallback(function()
		local v8 = { universeId = data.universeId, placeId = data.placeId, conversationId = 0 }
		local conversationId

		if FFlagBuildExperienceClickEventIds then
			conversationId = data.sessionId
		end

		v8.conversationId = conversationId
		sendBuildExperienceEvent("PLAYTEST_CLICK", v8, { context = "LatestVersionCard" })
		launchPlaytestWithLoadingState(data.placeId, "LatestVersionCard", true)
	end, { data.placeId, data.universeId, data.sessionId })

	local useCallback = React.useCallback
	local function fn()
		if FFlagBuildPublishSheetReturnOnBack and data.onOpenPublish ~= nil then
			local v8 = { universeId = data.universeId, placeId = data.placeId, conversationId = 0 }
			local conversationId

			if FFlagBuildExperienceClickEventIds then
				conversationId = data.sessionId
			end

			v8.conversationId = conversationId
			sendBuildExperienceEvent("PUBLISH_CLICK", v8, { context = "LatestVersionCard" })
			data.onOpenPublish()
		else
			if v7 == nil then
				return
			end

			local v8 = { universeId = data.universeId, placeId = data.placeId, conversationId = 0 }
			local conversationId

			if FFlagBuildExperienceClickEventIds then
				conversationId = data.sessionId
			end

			v8.conversationId = conversationId
			sendBuildExperienceEvent("PUBLISH_CLICK", v8, { context = "LatestVersionCard" })

			if data.onClose then
				data.onClose()
			end

			v7.navigate("BuildPublish", {
				target = v7.getParam("target") or {
					universeId = data.universeId,
					placeId = data.placeId
				}
			})
		end
	end

	local placeId = data.placeId
	local universeId = data.universeId
	local sessionId = data.sessionId
	local onClose = data.onClose
	local v8

	if FFlagBuildPublishSheetReturnOnBack then
		v8 = data.onOpenPublish
	end

	local onPublishActivated = useCallback(fn, { placeId, universeId, sessionId, onClose, v7, v8 })

	local entry = data.entry

	if entry == nil then
		return nil
	end

	local placeVersion

	if v2 then
		placeVersion = v2.placeVersion
	end

	local v9

	if placeVersion then
		v9 = VersionHistoryUtils.getVersionNumber(placeVersion)
	end

	local v10 = v3 == DataStatus.NotReady
	local v11 = not FFlagBuildCheckGamePermissions or data.permissions.canEdit
	local v12 = not FFlagBuildCheckGamePermissions or data.permissions.canPublish

	return {
		versionLabel = entry.versionLabel,
		title = entry.title,
		description = entry.description,
		playtestText = v6.playtest,
		publishText = v6.publish,
		isPlaytestDisabled = v5 or not v11,
		isPublishDisabled = v10 or v9 == entry.versionNumber or not v12,
		onPlaytestActivated = onPlaytestActivated,
		onPublishActivated = onPublishActivated,
		layoutOrder = data.layoutOrder,
		testId = data.testId
	}
end

return useLatestVersionCardViewModel
