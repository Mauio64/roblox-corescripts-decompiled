local IXPService = game:GetService("IXPService")
require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/GamePlayButton/PlayButtonTypes")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/React")
local useRoactService = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/RobloxAppHooks").useRoactService
local roactNetworking = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/RoactServiceTags").RoactNetworking
local RoactUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/RoactUtils")
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local VoiceChat = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/VoiceChat")

local openCentralOverlayForVerifiedEnableVoice = VoiceChat.AgeVerificationOverlay.OpenCentralOverlayForVerifiedEnableVoice
local apiPostRecordUserSeenModal = VoiceChat.AgeVerificationOverlay.ApiPostRecordUserSeenModal
local setShowAgeVerificationOverlay = VoiceChat.AgeVerificationOverlay.SetShowAgeVerificationOverlay
local useAppPolicy = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/UniversalAppPolicy").useAppPolicy

local getFStringVoiceUpsellLayer = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").GetFStringVoiceUpsellLayer
local fFlagLuaAppCloudClientPlayButtonOffer = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FFlagLuaAppCloudClientPlayButtonOffer

return function(p2, callback, callback2)
	local v5 = useRoactService(roactNetworking)
	local v6 = useDispatch()
	local v7 = useAppPolicy(function(p3)
		return {
			RequireExplicitVoiceConsent = p3.RequireExplicitVoiceConsent(),
			showVoiceOptInOverlayEnabled = p3.getShowVoiceUpsellV2()
		}
	end)

	local v8 = useSelector(function(p3)
		if p3.ShowAgeVerificationOverlay[p2] == nil then
			return {}
		end

		return p3.ShowAgeVerificationOverlay[p2]
	end)

	local isPlaceEnabledForVoice = v8.isPlaceEnabledForVoice
	local isUniverseEnabledForVoice = v8.isUniverseEnabledForVoice
	local showVoiceOptInOverlay = v8.showVoiceOptInOverlay
	local elegibleToSeeVoiceUpsell = v8.elegibleToSeeVoiceUpsell
	local isVoiceEnabled = v8.isVoiceEnabled

	return (React.useCallback(function(p3, p4)
		if isUniverseEnabledForVoice and elegibleToSeeVoiceUpsell then
			local fStringVoiceUpsellLayer = getFStringVoiceUpsellLayer()

			if fStringVoiceUpsellLayer ~= "" then
				IXPService:LogUserLayerExposure(fStringVoiceUpsellLayer)
			end
		end

		if showVoiceOptInOverlay and v7.showVoiceOptInOverlayEnabled then
			v6(openCentralOverlayForVerifiedEnableVoice({
				launchGame = function()
					if fFlagLuaAppCloudClientPlayButtonOffer then
						callback(p3, p4, { hasShownUpsell = true })
					else
						callback(p3, p4)
					end
				end,
				RequireExplicitVoiceConsent = v7.RequireExplicitVoiceConsent,
				postUserSeenModal = function()
					return v6(apiPostRecordUserSeenModal.Fetch(v5))
				end,
				setShowVoiceOptIn = function(p5)
					v6(setShowAgeVerificationOverlay(
						p2,
						isPlaceEnabledForVoice,
						isUniverseEnabledForVoice,
						p5.voiceEnabled,
						p5.showVoiceOptInOverlay
					))
				end
			}))
		else
			callback2(p3, p4)
		end
	end, {
		v5,
		p2,
		isPlaceEnabledForVoice,
		isUniverseEnabledForVoice,
		showVoiceOptInOverlay,
		v7.showVoiceOptInOverlayEnabled,
		v7.RequireExplicitVoiceConsent,
		isVoiceEnabled,
		callback,
		callback2,
		elegibleToSeeVoiceUpsell
	}))
end
