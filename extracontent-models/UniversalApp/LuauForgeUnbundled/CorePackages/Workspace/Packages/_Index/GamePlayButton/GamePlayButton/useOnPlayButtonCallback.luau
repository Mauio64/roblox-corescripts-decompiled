local ApiPostPreparePurchase = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/GamePlayButton/ApiPostPreparePurchase")
local GamePlayButtonShareLinkAnalytics = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/GamePlayButton/GamePlayButtonShareLinkAnalytics")
local OpenCentralOverlayForPurchaseGame = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/GamePlayButton/OpenCentralOverlayForPurchaseGame")
local module4 = require("@luauforge/bundled/bPN")
local PlayButtonReferralSource = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/GamePlayButton/PlayButtonReferralSource")
local PlayButtonStates = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/GamePlayButton/PlayButtonStates")
require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/GamePlayButton/PlayButtonTypes")

local usePlayButtonLaunchAfterSeventeenPlusUpsell = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/GamePlayButton/PlayButtonLaunchChecks/usePlayButtonLaunchAfterSeventeenPlusUpsell")
local usePlayButtonLaunchGame = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/GamePlayButton/PlayButtonLaunchChecks/usePlayButtonLaunchGame")

local usePlayButtonLaunchWithUxTreatment = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/GamePlayButton/PlayButtonLaunchChecks/usePlayButtonLaunchWithUxTreatment")

local useAgeVerificationOverlayCallback = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/GamePlayButton/PlayButtonLaunchChecks/useAgeVerificationOverlayCallback")

local usePrivatePlaytestLaunchWithUpsell = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/GamePlayButton/PlayButtonLaunchChecks/usePrivatePlaytestLaunchWithUpsell")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/React")
local RoactUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/RoactUtils")
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useRouteName = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/Navigation").useRouteName
local useRoactService = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/RobloxAppHooks").useRoactService
local RoactServiceTags = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/RoactServiceTags")
local roactAnalytics = RoactServiceTags.RoactAnalytics
local roactNetworking = RoactServiceTags.RoactNetworking
local appUpdateService = RoactServiceTags.AppUpdateService
local joinGamePlayButton = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/DiscoveryAnalytics").Points.joinGamePlayButton
local unlockPlayIntent = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/DiscoveryAnalytics").Events.unlockPlayIntent
local invalidPlayIntent = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/DiscoveryAnalytics").Events.invalidPlayIntent
local appEventIngestService = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/RoactServiceTags").AppEventIngestService
local discoveryEventErrorLogger = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/DiscoveryUtils").DiscoveryEventErrorLogger
local handleUpdate = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/RobloxAppUpdate").HandleUpdate
local launchPlaytestWithLoadingState = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/BuildExperiencePlaytestLaunch/launchPlaytestWithLoadingState")
local useGameProductInfoSelector = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/GameProductInfoRodux").useGameProductInfoSelector
local GameHydrationReact = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/GameHydrationReact")
local closeCentralOverlay = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/CentralOverlay").Thunks.CloseCentralOverlay
local fetchGamePlayabilityAndProductInfo = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/GameDetailRodux").FetchGamePlayabilityAndProductInfo
local PurchasePromptLite = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/PurchasePromptLite")
local productPurchaseSurface = PurchasePromptLite.Enums.ProductPurchaseSurface
local getIsUserEligibleForUnifiedPurchaseFlow = PurchasePromptLite.getIsUserEligibleForUnifiedPurchaseFlow
local getFFlagIsSquadEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").GetFFlagIsSquadEnabled
local getFFlagLuaAppEnableVirtualEventPlaceId = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").GetFFlagLuaAppEnableVirtualEventPlaceId
local fFlagShipUnifiedPurchaseFlowToPaidAccess = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FFlagShipUnifiedPurchaseFlowToPaidAccess
local createExperienceInvite = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/Squads/Thunks").CreateExperienceInvite

local squadExternalContractContext = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/SquadsCore/SquadExternalContractProvider").SquadExternalContractContext
local squadExperienceInviteType = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/SquadsCore/Enums").SquadExperienceInviteType
local squadExperienceInviteSource = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/SquadsCore/Enums").SquadExperienceInviteSource
require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/PlayabilityRodux")

local engineFeature = game:GetEngineFeature("CanPerformBinaryUpdateEnabled")
local fFlagEnableSquadRegroupExperimentation = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FFlagEnableSquadRegroupExperimentation
local fFlagLuaAppPlayableUxTreatment = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FFlagLuaAppPlayableUxTreatment
local fFlagEnablePrivatePartyStartJoin = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FFlagEnablePrivatePartyStartJoin

local fFlagLuaAppPlayButtonLoadingDurationTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FFlagLuaAppPlayButtonLoadingDurationTelemetry
local fFlagLuaAppLaunchWhenLoadingEdp = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FFlagLuaAppLaunchWhenLoadingEdp
local fFlagEnableGameJoinEarlyAccess = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FFlagEnableGameJoinEarlyAccess
local fFlagLuaAppLaunchWhenLoadingForce = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FFlagLuaAppLaunchWhenLoadingForce
local fFlagLuaAppPlayButtonPrivatePT = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FFlagLuaAppPlayButtonPrivatePT
local fFlagBuildExperienceUnreadService = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FFlagBuildExperienceUnreadService

local v5 = if fFlagBuildExperienceUnreadService then require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/DataHydration/CreatorAgentChat") else nil

local fFlagLuaAppPrivatePlaytestEarlyTesting = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FFlagLuaAppPrivatePlaytestEarlyTesting

local fFlagLuaAppPrivatePlaytestWithoutBuildMode = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FFlagLuaAppPrivatePlaytestWithoutBuildMode

local fFlagLuaAppPlayButtonPrivatePTEnableSingleButton = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FFlagLuaAppPlayButtonPrivatePTEnableSingleButton

local fFlagLuaAppPlayButtonPrivatePTEnableDualButton = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FFlagLuaAppPlayButtonPrivatePTEnableDualButton
local fFlagLuaAppCloudClientPlayButtonOffer = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FFlagLuaAppCloudClientPlayButtonOffer

local v6 = if fFlagLuaAppCloudClientPlayButtonOffer then require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/GamePlayButton/PlayButtonLaunchChecks/usePlayButtonLaunchWithCloudClientOffer") else nil

local function acknowledgePlaytestLaunch(p2)
	v5.getUnreadStore(false).acknowledge({
		kind = "playtest",
		universeId = tostring(p2)
	})
end

return function(universeId, p2, p3, p4, p5, p6, p7, p8)
	local v7 = useRoactService(roactAnalytics)
	local v8 = useRoactService(appUpdateService)
	local v9 = useRoactService(appEventIngestService)

	local v10 = useDispatch()
	local v11 = useSelector(function(p9)
		return p9.GameDetails[universeId]
	end)

	local v12 = GameHydrationReact.useGameInfo(universeId)
	local v13 = useGameProductInfoSelector(universeId)
	local v14 = useSelector(function(p9)
		return p9.PlayabilityStatus[universeId]
	end)

	local v15 = GameHydrationReact.useGameIcon(universeId)

	local v16 = useRouteName()
	local v17

	if getFFlagIsSquadEnabled() then
		v17 = React.useContext(squadExternalContractContext)
	else
		v17 = nil
	end

	local rootPlaceId = v11 and v11.rootPlaceId

	if not rootPlaceId then
		rootPlaceId = if v12 then v12.rootPlaceId or nil else nil
	end

	local v18

	if getFFlagLuaAppEnableVirtualEventPlaceId() and p7 ~= "0" then
		v18 = p7 or rootPlaceId
	else
		v18 = rootPlaceId
	end

	local name = v11 and v11.name

	if not name then
		name = if v12 then v12.name or nil else nil
	end

	local v19

	if fFlagLuaAppPlayButtonPrivatePT then
		local id = v11 and v11.creator and v11.creator.id or v12 and v12.creator and v12.creator.id or nil

		if id ~= nil then
			v19 = tostring(id)
		end
	end

	local v20 = usePlayButtonLaunchGame(universeId, v18, rootPlaceId, p2, p3, p5, p6)
	local v21

	if fFlagLuaAppCloudClientPlayButtonOffer then
		v21 = v6(universeId, v18, rootPlaceId, v14, v16, v20)
	end

	local v22

	if fFlagLuaAppPlayableUxTreatment then
		local v24 = if fFlagLuaAppCloudClientPlayButtonOffer then v21 else v20
		v22 = usePlayButtonLaunchWithUxTreatment(v14, universeId, v24, v16)
	end

	if not fFlagLuaAppPlayableUxTreatment then
		v22 = if fFlagLuaAppCloudClientPlayButtonOffer then v21 else v20
	end

	local v24 = usePlayButtonLaunchAfterSeventeenPlusUpsell(v14, universeId, v22, v16)

	if fFlagLuaAppCloudClientPlayButtonOffer then
		v20 = v21
	end

	local v26 = useAgeVerificationOverlayCallback(universeId, v20, v24)

	local v27 = React.useCallback(function(p9, p10)
		local v28

		if game:GetEngineFeature("VoiceChatSupported") then
			v28 = function()
				v26(p9, p10)
			end
		else
			v28 = function()
				v24(p9, p10)
			end
		end

		handleUpdate(v10, v8, engineFeature, v7, p3, v28)
	end, { v7, v8, engineFeature, p3, v26, v24, v10 })

	local v28 = useRoactService(roactNetworking)
	local v29 = fFlagLuaAppLaunchWhenLoadingForce or fFlagLuaAppLaunchWhenLoadingEdp and p8 == true
	local v30

	if fFlagLuaAppPlayButtonPrivatePT then
		local v31 = React.useCallback(function(callback, p9)
			local v32 = if v18 ~= nil then tonumber(v18) else nil

			if v32 == nil then
				discoveryEventErrorLogger.reportError(
					"PlaytestLaunchMissingPlaceId",
					`Cannot launch private Playtest without a valid placeId for universeId {universeId}`
				)

				return
			end

			local v33

			if fFlagLuaAppPrivatePlaytestEarlyTesting or fFlagLuaAppPrivatePlaytestWithoutBuildMode then
				v33 = launchPlaytestWithLoadingState(v32, p5, nil, nil, true)
			else
				v33 = launchPlaytestWithLoadingState(v32, p5, true)
			end

			if v33 and callback ~= nil then
				callback(p9)
			end
		end, { v18, p5, universeId })

		if fFlagLuaAppPlayButtonPrivatePTEnableSingleButton then
			v31 = v27
		end

		v30 = usePrivatePlaytestLaunchWithUpsell(v14, tostring(universeId), v31, p3, v16, v19)
	else
		v30 = nil
	end

	local useCallback = React.useCallback
	local function fn(playButtonState, p9, p10)
		joinGamePlayButton(v7.InfluxDb, "playButtonClicked", {
			isUniversalApp = true,
			referralSource = p2,
			placeId = rootPlaceId,
			buttonState = playButtonState and playButtonState or "Invalid",
			ctx = p3
		})

		if p2 == PlayButtonReferralSource.ExperienceDetailsLink then
			local v34 = if getFFlagLuaAppEnableVirtualEventPlaceId() then v18 else rootPlaceId
			GamePlayButtonShareLinkAnalytics(v7, {
				placeId = v34,
				playButtonState = playButtonState,
				universeId = universeId
			})
		end

		if playButtonState == PlayButtonStates.Playable or playButtonState == PlayButtonStates.ActionNeeded then
			if fFlagLuaAppPlayButtonPrivatePTEnableSingleButton then
				local privatePlaytestInfo = v14 and v14.privatePlaytestInfo or nil

				if playButtonState == PlayButtonStates.ActionNeeded and privatePlaytestInfo ~= nil then
					if fFlagBuildExperienceUnreadService then
						v5.getUnreadStore(false).acknowledge({
							kind = "playtest",
							universeId = tostring(universeId)
						})
					end

					v30(p9, "PlaytestPlayButtonClick")

					return
				elseif fFlagBuildExperienceUnreadService and privatePlaytestInfo ~= nil then
					v5.getUnreadStore(false).acknowledge({
						kind = "playtest",
						universeId = tostring(universeId)
					})
				end
			end

			v27(p9)
		elseif playButtonState == PlayButtonStates.PaidAccess then
			local price = v13 and v13.price or nil
			local productId = v13 and v13.productId or nil
			local sellerId = v13 and v13.sellerId or nil
			local universeId2 = v13 and v13.universeId or nil
			local function onFlowComplete()
				v10(closeCentralOverlay())
			end
			local function onPurchaseSuccess()
				v10(fetchGamePlayabilityAndProductInfo.Fetch(v28, universeId2))
			end
			local function initiateLegacyPurchaseFlow()
				v10(OpenCentralOverlayForPurchaseGame(universeId2, name, price, productId, sellerId, { v16 }))
			end

			if fFlagShipUnifiedPurchaseFlowToPaidAccess then
				v10(module4({
					productPayload = {
						universeId = universeId2,
						kind = "Experience",
						experienceName = name,
						experienceIconUrl = v15
					},
					purchaseCallbacks = {
						onFlowComplete = onFlowComplete,
						onPurchaseSuccess = onPurchaseSuccess
					},
					purchaseAnalyticsMetadata = {
						surface = productPurchaseSurface.PaidAccess
					}
				}))
			else
				getIsUserEligibleForUnifiedPurchaseFlow(v28):andThen(function(p11)
					if p11 then
						v10(module4({
							productPayload = {
								universeId = universeId2,
								kind = "Experience",
								experienceName = name,
								experienceIconUrl = v15
							},
							purchaseCallbacks = {
								onFlowComplete = onFlowComplete,
								onPurchaseSuccess = onPurchaseSuccess
							},
							purchaseAnalyticsMetadata = {
								surface = productPurchaseSurface.PaidAccess
							}
						}))
					else
						v10(OpenCentralOverlayForPurchaseGame(universeId2, name, price, productId, sellerId, { v16 }))
					end
				end):catch(function(p11)
					v10(OpenCentralOverlayForPurchaseGame(universeId2, name, price, productId, sellerId, { v16 }))
				end)
			end
		elseif playButtonState == PlayButtonStates.DemoMode then
			v27(p9, "DemoPlayButtonClick")
		elseif fFlagLuaAppPlayButtonPrivatePTEnableDualButton and playButtonState == PlayButtonStates.Playtest then
			if fFlagBuildExperienceUnreadService then
				v5.getUnreadStore(false).acknowledge({
					kind = "playtest",
					universeId = tostring(universeId)
				})
			end

			v30(p9, "PlaytestPlayButtonClick")
		elseif playButtonState == PlayButtonStates.FiatPaidAccess then
			if rootPlaceId and v13 and v13.fiatBasePriceId then
				v10(ApiPostPreparePurchase.Fetch(v28, rootPlaceId, universeId, v13.fiatBasePriceId))

				unlockPlayIntent(v9, {
					universeId = universeId,
					upsellName = "FiatPurchase",
					playabilityStatus = v14 and v14.playabilityStatus or nil,
					pageName = v16
				})
			end
		elseif playButtonState == PlayButtonStates.Loading then
			invalidPlayIntent(p3, {
				universeId = universeId,
				playButtonState = playButtonState,
				playabilityStatus = v14 and v14.playabilityStatus or nil,
				pageName = if fFlagLuaAppPlayButtonLoadingDurationTelemetry then v16 else nil
			})

			if v29 then
				v27(p9)
			end
		elseif getFFlagIsSquadEnabled() and playButtonState == PlayButtonStates.PlayableWithParty then
			if rootPlaceId then
				local default

				if fFlagEnableSquadRegroupExperimentation then
					default = squadExperienceInviteSource.Default
				end

				local v35 = if fFlagEnablePrivatePartyStartJoin and p10 and p10.isPrivateParty then squadExperienceInviteType.PlayWithPartyInPrivatePartyServer else nil
				v10(createExperienceInvite(rootPlaceId, v17, default, v35))
			end
		elseif playButtonState == PlayButtonStates.WaitingForParty then
			invalidPlayIntent(p3, {
				universeId = universeId,
				playButtonState = playButtonState,
				playabilityStatus = v14 and v14.playabilityStatus or nil,
				pageName = if fFlagLuaAppPlayButtonLoadingDurationTelemetry then v16 else nil
			})
		elseif
			playButtonState == PlayButtonStates.UnplayableOther
			or fFlagEnableGameJoinEarlyAccess and playButtonState == PlayButtonStates.EarlyAccessLocked
		then
			invalidPlayIntent(p3, {
				universeId = universeId,
				playButtonState = playButtonState,
				playabilityStatus = v14 and v14.playabilityStatus or nil,
				pageName = if fFlagLuaAppPlayButtonLoadingDurationTelemetry then v16 else nil
			})
		else
			error(`invalid play button state {playButtonState}!`)
		end
	end

	local v33

	if getFFlagLuaAppEnableVirtualEventPlaceId() or fFlagLuaAppPlayButtonPrivatePT then
		v33 = v18
	end

	local v34 = if fFlagLuaAppPlayButtonPrivatePT then p5 else nil
	local v35 = if fFlagLuaAppPlayButtonPrivatePT then v30 else nil
	local v36 = if getFFlagIsSquadEnabled() then v17 else nil
	local v31 = {
		v7,
		v8,
		engineFeature,
		universeId,
		v33,
		rootPlaceId,
		name,
		p2,
		p3,
		v27,
		v13,
		v16,
		v34,
		v35,
		v36,
		v14,
		nil,
		nil,
		nil,
		nil,
		nil
	}
	local v37 = if fFlagLuaAppLaunchWhenLoadingForce or fFlagLuaAppLaunchWhenLoadingEdp then v29 else nil
	v31[17], v31[18], v31[19], v31[20], v31[21] = v10, v9, v15, v28, v37
	return (useCallback(fn, v31))
end
