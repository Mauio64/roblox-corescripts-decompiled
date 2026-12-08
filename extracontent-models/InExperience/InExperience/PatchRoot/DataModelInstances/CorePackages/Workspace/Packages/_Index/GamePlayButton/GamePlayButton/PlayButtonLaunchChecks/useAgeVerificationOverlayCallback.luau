local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local IXPService = game:GetService("IXPService")
require(GamePlayButton.PlayButtonTypes)
local parent = GamePlayButton.Parent

local React = require(parent.React)
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useRoactService = RobloxAppHooks.useRoactService
local RoactServiceTags = require(parent.RoactServiceTags)
local RoactNetworking = RoactServiceTags.RoactNetworking
local RoactUtils = require(parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local VoiceChat = require(parent.VoiceChat)

local OpenCentralOverlayForVerifiedEnableVoice = VoiceChat.AgeVerificationOverlay.OpenCentralOverlayForVerifiedEnableVoice
local ApiPostRecordUserSeenModal = VoiceChat.AgeVerificationOverlay.ApiPostRecordUserSeenModal
local SetShowAgeVerificationOverlay = VoiceChat.AgeVerificationOverlay.SetShowAgeVerificationOverlay
local UniversalAppPolicy = require(parent.UniversalAppPolicy)
local useAppPolicy = UniversalAppPolicy.useAppPolicy

local SharedFlags = require(parent.SharedFlags)
local GetFStringVoiceUpsellLayer = SharedFlags.GetFStringVoiceUpsellLayer
local SharedFlags2 = require(parent.SharedFlags)
local FFlagLuaAppCloudClientPlayButtonOffer = SharedFlags2.FFlagLuaAppCloudClientPlayButtonOffer

return function(p, callback, callback2)
	local v = useRoactService(RoactNetworking)
	local v2 = useDispatch()
	local v3 = useAppPolicy(function(p2)
		return {
			RequireExplicitVoiceConsent = p2.RequireExplicitVoiceConsent(),
			showVoiceOptInOverlayEnabled = p2.getShowVoiceUpsellV2()
		}
	end)

	local v4 = useSelector(function(p2)
		if p2.ShowAgeVerificationOverlay[p] == nil then
			return {}
		end

		return p2.ShowAgeVerificationOverlay[p]
	end)

	local isPlaceEnabledForVoice = v4.isPlaceEnabledForVoice
	local isUniverseEnabledForVoice = v4.isUniverseEnabledForVoice
	local showVoiceOptInOverlay = v4.showVoiceOptInOverlay
	local elegibleToSeeVoiceUpsell = v4.elegibleToSeeVoiceUpsell
	local isVoiceEnabled = v4.isVoiceEnabled

	return (React.useCallback(function(p2, p3: string?)
		if isUniverseEnabledForVoice and elegibleToSeeVoiceUpsell then
			local fStringVoiceUpsellLayer = GetFStringVoiceUpsellLayer()

			if fStringVoiceUpsellLayer ~= "" then
				IXPService:LogUserLayerExposure(fStringVoiceUpsellLayer)
			end
		end

		if showVoiceOptInOverlay and v3.showVoiceOptInOverlayEnabled then
			v2(OpenCentralOverlayForVerifiedEnableVoice({
				launchGame = function()
					if FFlagLuaAppCloudClientPlayButtonOffer then
						callback(p2, p3, { hasShownUpsell = true })
					else
						callback(p2, p3)
					end
				end,
				RequireExplicitVoiceConsent = v3.RequireExplicitVoiceConsent,
				postUserSeenModal = function()
					return v2(ApiPostRecordUserSeenModal.Fetch(v))
				end,
				setShowVoiceOptIn = function(p4)
					v2(SetShowAgeVerificationOverlay(
						p,
						isPlaceEnabledForVoice,
						isUniverseEnabledForVoice,
						p4.voiceEnabled,
						p4.showVoiceOptInOverlay
					))
				end
			}))
		else
			callback2(p2, p3)
		end
	end, {
		v,
		p,
		isPlaceEnabledForVoice,
		isUniverseEnabledForVoice,
		showVoiceOptInOverlay,
		v3.showVoiceOptInOverlayEnabled,
		v3.RequireExplicitVoiceConsent,
		isVoiceEnabled,
		callback,
		callback2,
		elegibleToSeeVoiceUpsell
	}))
end
