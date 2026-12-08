local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
require(GamePlayButton.PlayButtonTypes)
local GetFFlagLuaAppFetchPlayabilityKillSwitch = require(GamePlayButton.Flags.GetFFlagLuaAppFetchPlayabilityKillSwitch)
local FetchGamePlayButtonData = require(GamePlayButton.FetchGamePlayButtonData)

local parent = GamePlayButton.Parent
local React = require(parent.React)
local RoactUtils = require(parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useRoactService = RobloxAppHooks.useRoactService
local RoactServiceTags = require(parent.RoactServiceTags)
local RoactNetworking = RoactServiceTags.RoactNetworking
local RoactServiceTags2 = require(parent.RoactServiceTags)
local AppEventIngestService = RoactServiceTags2.AppEventIngestService
local DiscoveryTypes = require(parent.DiscoveryTypes)
local PlayabilityStatusEnum = DiscoveryTypes.PlayabilityStatusEnum
require(parent.PlayabilityRodux)
local GameDetailRodux = require(parent.GameDetailRodux)
local FetchGamePlayabilityAndProductInfo = GameDetailRodux.FetchGamePlayabilityAndProductInfo
local VoiceChat = require(parent.VoiceChat)
local OpenAgeVerificationModal = VoiceChat.AgeVerificationOverlay.OpenAgeVerificationModal

local useContextualParentalControlsUpsell = require(GamePlayButton.PlayButtonLaunchChecks.useContextualParentalControlsUpsell)

local delayedAmpWizardCompletionCallbackOverride = require(GamePlayButton.PlayButtonLaunchChecks.delayedAmpWizardCompletionCallbackOverride)
local DiscoveryAnalytics = require(parent.DiscoveryAnalytics)
local unlockPlayIntent = DiscoveryAnalytics.Events.unlockPlayIntent
local AmpUpsell = require(parent.AmpUpsell)
local OpenAmpWizardContainer = AmpUpsell.OpenAmpWizardContainer

local SharedFlags = require(parent.SharedFlags)
local FFlagLuaAppPlayButtonAmpAgeCheckFlow = SharedFlags.FFlagLuaAppPlayButtonAmpAgeCheckFlow

local SharedFlags2 = require(parent.SharedFlags)
local FStringLuaAppPlayButtonAgeCheckAmpFeatureName = SharedFlags2.FStringLuaAppPlayButtonAgeCheckAmpFeatureName

local SharedFlags3 = require(parent.SharedFlags)
local FStringLuaAppPlayButtonAgeCheckAmpNameSpace = SharedFlags3.FStringLuaAppPlayButtonAgeCheckAmpNameSpace
local SharedFlags4 = require(parent.SharedFlags)
local FFlagLuaAppParentApprovedExperiences = SharedFlags4.FFlagLuaAppParentApprovedExperiences
local SharedFlags5 = require(parent.SharedFlags)
local FFlagLuaAppPlayButtonWizardCloseDelay = SharedFlags5.FFlagLuaAppPlayButtonWizardCloseDelay
local SharedFlags6 = require(parent.SharedFlags)
local FIntLuaAppPlayButtonWizardCloseDelayMs = SharedFlags6.FIntLuaAppPlayButtonWizardCloseDelayMs
local v = FFlagLuaAppPlayButtonAmpAgeCheckFlow and "gameJoinAgeCheckRequired" or nil
return function(p, universeId, callback, pageName: string?)
	local v2 = useRoactService(RoactNetworking)
	local v3 = useRoactService(AppEventIngestService)

	local v4 = useDispatch()

	local v5 = React.useCallback(function(upsellName)
		unlockPlayIntent(v3, {
			universeId = universeId,
			upsellName = upsellName,
			playabilityStatus = p and p.playabilityStatus or nil,
			pageName = pageName
		})
	end, { v3, universeId, p, pageName })

	local v6 = nil
	local v7

	if FFlagLuaAppParentApprovedExperiences then
		v7, v6 = useContextualParentalControlsUpsell(universeId, callback, pageName)
	else
		v7 = useContextualParentalControlsUpsell(universeId, callback, pageName)
	end

	local v8

	if FFlagLuaAppPlayButtonAmpAgeCheckFlow then
		v8 = React.useCallback(function()
			v4(FetchGamePlayButtonData.Fetch(v2, universeId, true))
		end, { v4, v2, universeId })
	else
		v8 = nil
	end

	local useCallback = React.useCallback
	local function fn(p2, p3: string?)
		if not p then
			callback(p2, p3)
		elseif
			(p.playabilityStatus == PlayabilityStatusEnum.ContextualPlayabilityUnverifiedSeventeenPlusUser or p.playabilityStatus == PlayabilityStatusEnum.ContextualPlayabilityAgeRecommendationParentalControls or FFlagLuaAppPlayButtonAmpAgeCheckFlow and p.playabilityStatus == PlayabilityStatusEnum.ContextualPlayabilityAgeCheckRequired or FFlagLuaAppParentApprovedExperiences and p.playabilityStatus == PlayabilityStatusEnum.ContextualPlayabilityRequireParentApproval)
			and not GetFFlagLuaAppFetchPlayabilityKillSwitch()
		then
			v4(FetchGamePlayabilityAndProductInfo.Fetch(v2, universeId)):andThen(function(p4)
				if
					p4 == PlayabilityStatusEnum.ContextualPlayabilityUnverifiedSeventeenPlusUser
					or FFlagLuaAppPlayButtonAmpAgeCheckFlow
					and p4 == PlayabilityStatusEnum.ContextualPlayabilityAgeCheckRequired
				then
					if FFlagLuaAppPlayButtonAmpAgeCheckFlow then
						local v9

						if pageName then
							v9 = `{v}-{pageName}`
						else
							v9 = v
						end

						local v10

						if FFlagLuaAppPlayButtonWizardCloseDelay then
							v10 = delayedAmpWizardCompletionCallbackOverride(v8, FIntLuaAppPlayButtonWizardCloseDelayMs)
						end

						v4(OpenAmpWizardContainer(
							FStringLuaAppPlayButtonAgeCheckAmpFeatureName,
							v8,
							nil,
							v9,
							nil,
							FStringLuaAppPlayButtonAgeCheckAmpNameSpace,
							nil,
							nil,
							v10
						))
					else
						v4(OpenAgeVerificationModal(universeId))
					end

					v5(FFlagLuaAppPlayButtonAmpAgeCheckFlow and "AgeCheckRequired" or "AgeVerificationUnverifiedSeventeenPlusUser")
				else
					if p4 == PlayabilityStatusEnum.ContextualPlayabilityAgeRecommendationParentalControls then
						v7()
						return
					end

					if
						FFlagLuaAppParentApprovedExperiences
						and p4 == PlayabilityStatusEnum.ContextualPlayabilityRequireParentApproval
					then
						v6(p2, p3)
						return
					end

					callback(p2, p3)

					v5("GameLaunch")
				end
			end):catch(function()
				callback(p2, p3)

				v5("GameLaunch")
			end)
		else
			callback(p2, p3)
		end
	end

	local v9

	if FFlagLuaAppParentApprovedExperiences then
		v9 = v6
	end

	local v10

	if FFlagLuaAppPlayButtonAmpAgeCheckFlow then
		v10 = v8
	end

	local v11

	if FFlagLuaAppPlayButtonAmpAgeCheckFlow then
		v11 = v4
	end

	return (useCallback(fn, {
		v2,
		universeId,
		p,
		callback,
		v5,
		v7,
		v9,
		v10,
		v11,
		pageName
	}))
end
