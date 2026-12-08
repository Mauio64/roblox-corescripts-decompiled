local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
require(GamePlayButton.PlayButtonTypes)
local FetchGamePlayButtonData = require(GamePlayButton.FetchGamePlayButtonData)
local PlayButtonUpsellBody = require(GamePlayButton.PlayButtonUpsellBody)

local parent = GamePlayButton.Parent
local React = require(parent.React)
local RoactUtils = require(parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local RoactUtils2 = require(parent.RoactUtils)
local useSelector = RoactUtils2.Hooks.RoactRodux.useSelector
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useRoactService = RobloxAppHooks.useRoactService
local RoactServiceTags = require(parent.RoactServiceTags)
local RoactNetworking = RoactServiceTags.RoactNetworking
local RoactServiceTags2 = require(parent.RoactServiceTags)
local AppEventIngestService = RoactServiceTags2.AppEventIngestService
local Loggers = require(parent.Loggers)
local flaggedMutedError = Loggers.flaggedMutedError
local GameHydrationReact = require(parent.GameHydrationReact)
local GameDetailRodux = require(parent.GameDetailRodux)
local FetchUserSettingsAndOptions = GameDetailRodux.FetchUserSettingsAndOptions
local Dash = require(parent.Dash)
local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local NavigationRodux = require(parent.NavigationRodux)
local NavigateDown = NavigationRodux.Thunks.NavigateDown
local NavigationRodux2 = require(parent.NavigationRodux)
local NavigateBack = NavigationRodux2.Thunks.NavigateBack
local SharedFlags = require(parent.SharedFlags)
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local navigationCommands

if FFlagSignalsNavP3Dispatch then
	local RobloxAppNavigation = require(parent.RobloxAppNavigation)
	navigationCommands = RobloxAppNavigation.NavigationCommands
else
	navigationCommands = nil
end

local DiscoveryRouting = require(parent.DiscoveryRouting)
local OpenCloseOnlyInteractiveAlert = DiscoveryRouting.OpenCloseOnlyInteractiveAlert
local DiscoveryRouting2 = require(parent.DiscoveryRouting)
local OpenPlayButtonUpsellDialog = DiscoveryRouting2.OpenPlayButtonUpsellDialog
local CentralOverlay = require(parent.CentralOverlay)
local CloseCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local UniversalAppPolicy = require(parent.UniversalAppPolicy)
local useAppPolicy = UniversalAppPolicy.useAppPolicy
local AmpUpsell = require(parent.AmpUpsell)
local OpenAmpWizardContainer = AmpUpsell.OpenAmpWizardContainer
local AmpUpsell2 = require(parent.AmpUpsell)
local AuthAnalytics = require(parent.AuthAnalytics)
local authButtonClick = AuthAnalytics.Events.authButtonClick
local LoggingProtocol = require(parent.LoggingProtocol)
local DiscoveryTypes = require(parent.DiscoveryTypes)
local PlayabilityStatusEnum = DiscoveryTypes.PlayabilityStatusEnum
local DiscoveryAnalytics = require(parent.DiscoveryAnalytics)
local unlockPlayIntent = DiscoveryAnalytics.Events.unlockPlayIntent

local delayedAmpWizardCompletionCallbackOverride = require(GamePlayButton.PlayButtonLaunchChecks.delayedAmpWizardCompletionCallbackOverride)

local defineFastInt = game:DefineFastInt("UnknownUpsellErrorEventHundredthsPercent", 0)
local defineFastString = game:DefineFastString(
	"LuaAppUpsellMaturityRatingToSettingMapping",
	"mild=NinePlus,moderate=ThirteenPlus,restricted=SeventeenPlus,unrated=ThirteenPlus"
)

local SharedFlags2 = require(parent.SharedFlags)
local FFlagLuaAppParentUpsellPolicy = SharedFlags2.FFlagLuaAppParentUpsellPolicy
local SharedFlags3 = require(parent.SharedFlags)
local FFlagLuaAppPlayButtonAmpAgeCheckFlow = SharedFlags3.FFlagLuaAppPlayButtonAmpAgeCheckFlow

local SharedFlags4 = require(parent.SharedFlags)
local FStringLuaAppPlayButtonAgeCheckAmpFeatureName = SharedFlags4.FStringLuaAppPlayButtonAgeCheckAmpFeatureName

local SharedFlags5 = require(parent.SharedFlags)
local FStringLuaAppPlayButtonAgeCheckAmpNameSpace = SharedFlags5.FStringLuaAppPlayButtonAgeCheckAmpNameSpace
local SharedFlags6 = require(parent.SharedFlags)
local FFlagLuaAppVpcUpsellNamespace = SharedFlags6.FFlagLuaAppVpcUpsellNamespace

local SharedFlags7 = require(parent.SharedFlags)
local FStringLuaAppVpcSettingsChangeAmpNameSpace = SharedFlags7.FStringLuaAppVpcSettingsChangeAmpNameSpace

local SharedFlags8 = require(parent.SharedFlags)
local FStringLuaAppVpcAccountManagementAmpNameSpace = SharedFlags8.FStringLuaAppVpcAccountManagementAmpNameSpace
local SharedFlags9 = require(parent.SharedFlags)
local FFlagLuaAppParentApprovedExperiences = SharedFlags9.FFlagLuaAppParentApprovedExperiences
local AmpUpsell3 = require(parent.AmpUpsell)
local GetFFlagEnableAmpWizardVPCNavigationFix = AmpUpsell3.GetFFlagEnableAmpWizardVPCNavigationFix
local FFlagEnablePlayButtonWizardVPCPrologue = require(GamePlayButton.Flags.FFlagEnablePlayButtonWizardVPCPrologue)
local FFlagLuaAppPlayButtonOdpEventUniverseId = require(GamePlayButton.Flags.FFlagLuaAppPlayButtonOdpEventUniverseId)
local FFlagLuaAppGameJoinVpcUseUfo = require(GamePlayButton.Flags.FFlagLuaAppGameJoinVpcUseUfo)
local SharedFlags10 = require(parent.SharedFlags)
local FFlagLuaAppPlayButtonWizardCloseDelay = SharedFlags10.FFlagLuaAppPlayButtonWizardCloseDelay
local SharedFlags11 = require(parent.SharedFlags)
local FIntLuaAppPlayButtonWizardCloseDelayMs = SharedFlags11.FIntLuaAppPlayButtonWizardCloseDelayMs

local _ = {
	SelfUpdateSetting = "SelfUpdateSetting",
	ParentalConsent = "ParentalConsent",
	ContentAgeRestrictionVerification = "ContentAgeRestrictionVerification"
}

local function parseContentMaturityMappingString(value: string)
	if value == "" then
		return {}
	end

	local v = string.split(value, ",")
	local result = {}

	for _, v2 in v do
		local v3 = string.split(v2, "=")

		if #v3 == 2 and v3[1] ~= "" and v3[2] ~= "" then
			result[v3[1]] = v3[2]
		else
			error(`Invalid content maturity mapping string {value}`)
		end
	end

	return result
end

local function safeParseContentMaturityMappingString(defineFastString2: string)
	local success, result = pcall(function()
		return parseContentMaturityMappingString(defineFastString2)
	end)

	if success then
		return result
	end

	flaggedMutedError(
		"ExperienceParentalControlsUpsellContentMaturityMappingParsingError",
		`Error parsing content maturity mapping string {defineFastString2}, error is: {result}`
	)

	return {}
end

local v = safeParseContentMaturityMappingString(defineFastString)

return function(universeId: string, callback, pageName: string?)
	local v2 = useRoactService(RoactNetworking)
	local v3 = useRoactService(AppEventIngestService)
	local v4 = useDispatch()
	local v5

	if FFlagLuaAppGameJoinVpcUseUfo then
		v5 = AmpUpsell2.useVpcLauncher()
	else
		v5 = nil
	end

	local v6 = useSelector(function(p)
		local ageRecommendation = p.AgeRecommendations[universeId]

		if
			ageRecommendation
			and ageRecommendation.summary
			and ageRecommendation.summary.ageRecommendation
			and ageRecommendation.summary.ageRecommendation.contentMaturity
		then
			return ageRecommendation.summary.ageRecommendation.contentMaturity
		end

		return nil
	end)

	local v7 = GameHydrationReact.useGameInfo(universeId)
	local contentMaturity = v7 and v7.contentMaturity

	local contentMaturityRating = v6 or contentMaturity

	local v8 = useLocalization({
		unplayableTitleText = "Feature.ExperienceDetails.RestrictedUnplayableModal.Label.Title",
		unplayableBodyText = "Feature.ExperienceDetails.RestrictedUnplayableModal.Label.Body",
		unplayableButtonText = "Feature.ExperienceDetails.RestrictedUnplayableModal.Action.Ok",
		askYourParentTitleText = "Feature.ExperienceDetails.AskYourParentModal.Label.Title",
		askYourParentBodyText = "Feature.ExperienceDetails.AskYourParentModal.Label.Body",
		askYourParentToAllowGameBodyText = FFlagLuaAppParentApprovedExperiences and "Feature.ExperienceDetails.AskYourParentToAllowGameModal.Label.Body" or nil,
		askYourParentActionButtonText = "Feature.ExperienceDetails.AskYourParentModal.Action.AskNow",
		askYourParentCancelButtonText = "Feature.ExperienceDetails.AskYourParentModal.Action.Cancel",
		consoleSelfUpdateSettingTitleText = "Feature.ExperienceDetails.UpdateMaturitySettingModal.Console.Label.Title",
		consoleSelfUpdateSettingBodyText = "Feature.ExperienceDetails.UpdateMaturitySettingModal.Console.Label.Body",
		consoleSelfUpdateSettingButtonText = "Feature.ExperienceDetails.UpdateMaturitySettingModal.Console.Action.Ok"
	})

	local v9 = React.useCallback(function(p, p2, p3, p4, p5, p6, p7, p8)
		if not FFlagLuaAppPlayButtonAmpAgeCheckFlow then
			p5 = nil
		end

		if not (FFlagLuaAppPlayButtonAmpAgeCheckFlow or FFlagLuaAppVpcUpsellNamespace) then
			p6 = nil
		end

		if not FFlagLuaAppPlayButtonWizardCloseDelay then
			p7 = nil
		end

		local v9 = FFlagEnablePlayButtonWizardVPCPrologue and p8 and true or nil

		if not FFlagEnablePlayButtonWizardVPCPrologue then
			p8 = nil
		end

		v4(OpenAmpWizardContainer(p, p2, p3, p4, p5, p6, nil, nil, p7, v9, p8))
	end, { v4 })

	local v10 = React.useCallback(function(featureName, localizationStrings, onCloseModal, onCancelled)
		local v10 = {
			name = AppPage.AccountSettingsUpsell,
			extraProps = {
				featureName = featureName,
				localizationStrings = localizationStrings,
				onCloseModal = onCloseModal,
				onCancelled = onCancelled
			}
		}

		if FFlagSignalsNavP3Dispatch then
			navigationCommands.down(navigationCommands.fromLegacyPage(v10), true)
		else
			v4(NavigateDown(v10, true))
		end
	end, { v4 })

	local v11 = React.useCallback(function(p, p2, p3, p4, p5, p6, p7)
		v4(OpenPlayButtonUpsellDialog(p, p2, p3, p4, p5, p6, p7))
	end, { v4 })

	local v12 = React.useCallback(function(p, p2, p3, p4, p5)
		v4(OpenCloseOnlyInteractiveAlert(p, p2, p3, p4, p5))
	end, { v4 })

	local v13 = React.useCallback(function()
		if FFlagSignalsNavP3Dispatch then
			navigationCommands.back(true)
		else
			v4(NavigateBack(true))
		end
	end, { v4 })

	local v14 = React.useCallback(function()
		v4(CloseCentralOverlay())
	end, { v4 })

	local onComplete = React.useCallback(function()
		v4(FetchGamePlayButtonData.Fetch(v2, universeId, true))
	end, { v4, v2, universeId })

	local v15 = React.useCallback(function()
		v13()

		onComplete()
	end, { v13, onComplete })

	local onCloseModal = React.useCallback(function()
		v14()

		authButtonClick("gameJoinContentMaturityLock", "cancelAskParent")

		onComplete()
	end, { v14, onComplete })
	local v16

	if FFlagEnablePlayButtonWizardVPCPrologue then
		local useCallback = React.useCallback
		local function fn(bodyText: string)
			local config = {
				titleText = v8.askYourParentTitleText,
				bodyText = 0,
				bodyContent = 0,
				confirmText = 0,
				cancelText = 0,
				cancelFirst = true,
				dialogSize = "Medium",
				hasBackdrop = true,
				onCloseCancels = true
			}
			local bodyText2

			if FFlagLuaAppGameJoinVpcUseUfo or FFlagLuaAppVpcUpsellNamespace then
				bodyText2 = bodyText
			end

			config.bodyText = bodyText2

			config.bodyContent = React.createElement(PlayButtonUpsellBody, {
				bodyText = bodyText,
				onCloseModal = onCloseModal
			})

			config.confirmText = v8.askYourParentActionButtonText
			config.cancelText = v8.askYourParentCancelButtonText
			local v17 = {
				config = config,
				onConfirm = function()
					authButtonClick("gameJoinContentMaturityLock", "askParent")
				end,
				onCancel = function()
					authButtonClick("gameJoinContentMaturityLock", "cancelAskParent")
				end,
				odpEventUniverseId = 0
			}
			local odpEventUniverseId

			if FFlagLuaAppPlayButtonOdpEventUniverseId then
				odpEventUniverseId = universeId
			end

			v17.odpEventUniverseId = odpEventUniverseId
			return v17
		end

		local askYourParentTitleText = v8.askYourParentTitleText
		local askYourParentActionButtonText = v8.askYourParentActionButtonText
		local askYourParentCancelButtonText = v8.askYourParentCancelButtonText
		local v17

		if FFlagLuaAppPlayButtonOdpEventUniverseId then
			v17 = universeId
		end

		v16 = useCallback(fn, {
			askYourParentTitleText,
			askYourParentActionButtonText,
			askYourParentCancelButtonText,
			onCloseModal,
			v17
		})
	else
		v16 = nil
	end

	local useCallback = React.useCallback
	local function fn(contentAgeRestriction: string?, prologueOptions)
		v14()

		if not FFlagEnablePlayButtonWizardVPCPrologue then
			authButtonClick("gameJoinContentMaturityLock", "askParent")
		end

		local v17 = FFlagLuaAppParentApprovedExperiences
		local featureName = v17 and "CanApproveExperience" or "CanChangeSetting"
		local nameSpace

		if FFlagLuaAppVpcUpsellNamespace then
			if v17 then
				nameSpace = FStringLuaAppVpcAccountManagementAmpNameSpace
			else
				nameSpace = FStringLuaAppVpcSettingsChangeAmpNameSpace
			end
		end

		local v18 = v17 and { universeId = universeId, experienceManagementAction = "Approve" }
			or { contentAgeRestriction = contentAgeRestriction }
		local completionCallback

		if GetFFlagEnableAmpWizardVPCNavigationFix() then
			completionCallback = onComplete
		else
			completionCallback = v13
		end

		if not FFlagEnablePlayButtonWizardVPCPrologue then
			prologueOptions = nil
		end

		if v5 then
			v5({
				request = {
					requestType = v17 and "ManageExperience" or "UpdateUserSetting",
					requestDetails = v18
				},
				legacy = {
					featureName = featureName,
					nameSpace = nameSpace,
					recourseData = v18,
					entryPointEventCtx = "gameJoinContentMaturityLock",
					completionCallback = completionCallback,
					usePrologue = prologueOptions and true or nil,
					prologueOptions = prologueOptions
				},
				onComplete = onComplete
			})
		else
			v9(
				featureName,
				completionCallback,
				v18,
				"gameJoinContentMaturityLock",
				nil,
				nameSpace,
				nil,
				prologueOptions
			)
		end
	end

	local v17

	if GetFFlagEnableAmpWizardVPCNavigationFix() then
		v17 = onComplete
	end

	local v18

	if not GetFFlagEnableAmpWizardVPCNavigationFix() then
		v18 = v13
	end

	local v19

	if FFlagLuaAppGameJoinVpcUseUfo then
		v19 = onComplete
	end

	local v20

	if
		FFlagLuaAppParentApprovedExperiences
		or FFlagEnablePlayButtonWizardVPCPrologue and FFlagLuaAppPlayButtonOdpEventUniverseId
	then
		v20 = universeId
	end

	local v21 = useCallback(fn, { v9, v17, v18, v14, v5, v19, v20 })

	local v22 = React.useCallback(function(upsellName: string, p: string?)
		local v22 = {
			universeId = universeId,
			upsellName = upsellName,
			playabilityStatus = 0,
			pageName = 0
		}
		local playabilityStatus

		if FFlagLuaAppParentApprovedExperiences then
			playabilityStatus = p or PlayabilityStatusEnum.ContextualPlayabilityAgeRecommendationParentalControls
		else
			playabilityStatus = PlayabilityStatusEnum.ContextualPlayabilityAgeRecommendationParentalControls
		end

		v22.playabilityStatus = playabilityStatus

		v22.pageName = pageName
		unlockPlayIntent(v3, v22)
	end, { v3, universeId, pageName })
	local v23

	if FFlagLuaAppParentUpsellPolicy then
		v23 = useAppPolicy(function(p)
			return p.getShouldShowVpcPlayButtonUpsells()
		end)
	else
		v23 = nil
	end

	local v24 = useAppPolicy(function(p)
		return p.getWebViewSupport()
	end)
	local v25

	if FFlagLuaAppParentApprovedExperiences then
		local useCallback2 = React.useCallback
		local function fn2(p)
			if FFlagLuaAppParentUpsellPolicy and not v23 then
				callback(p)

				v22("GameLaunch", PlayabilityStatusEnum.ContextualPlayabilityRequireParentApproval)
			else
				if FFlagEnablePlayButtonWizardVPCPrologue then
					v21(nil, v16(v8.askYourParentToAllowGameBodyText))
				else
					v11(
						v8.askYourParentTitleText,
						v8.askYourParentToAllowGameBodyText,
						v8.askYourParentActionButtonText,
						v8.askYourParentCancelButtonText,
						v21,
						onCloseModal,
						onCloseModal
					)
				end

				v22("ParentApprovedExperience", PlayabilityStatusEnum.ContextualPlayabilityRequireParentApproval)
			end
		end

		local askYourParentTitleText = v8.askYourParentTitleText
		local askYourParentToAllowGameBodyText = v8.askYourParentToAllowGameBodyText
		local askYourParentActionButtonText = v8.askYourParentActionButtonText
		local askYourParentCancelButtonText = v8.askYourParentCancelButtonText
		local v26

		if FFlagEnablePlayButtonWizardVPCPrologue then
			v26 = v16
		end

		v25 = useCallback2(fn2, {
			v11,
			v21,
			onCloseModal,
			v22,
			callback,
			v23,
			askYourParentTitleText,
			askYourParentToAllowGameBodyText,
			askYourParentActionButtonText,
			askYourParentCancelButtonText,
			v26
		})
	end

	local useCallback2 = React.useCallback
	local function fn2(p)
		if FFlagLuaAppParentUpsellPolicy and not v23 then
			callback(p)

			v22("GameLaunch")
		else
			FetchUserSettingsAndOptions(v2):andThen(function(p2)
				local contentAgeRestriction = p2.contentAgeRestriction

				if contentAgeRestriction and contentMaturityRating then
					assert(contentMaturityRating, "Content maturity rating must be present to show correct upsell")

					if v[contentMaturityRating] then
						local v26 = v[contentMaturityRating]

						local v27 = Dash.find(contentAgeRestriction.options, function(p3)
							return p3 and p3.option and p3.option.optionValue == v26 and true or false
						end)

						if v27 then
							local requirement = v27.requirement

							if requirement == "SelfUpdateSetting" then
								if v24 then
									v10(
										"gameJoinContentMaturityLock",
										{
											title = "Feature.ExperienceDetails.UpdateMaturitySettingModal.Label.Title",
											message = "Feature.ExperienceDetails.UpdateMaturitySettingModal.Label.Body",
											buttonCancel = "Feature.ExperienceDetails.UpdateMaturitySettingModal.Action.Cancel",
											buttonSettings = "Feature.ExperienceDetails.UpdateMaturitySettingModal.Action.GoToSettings"
										},
										v15,
										v15
									)
								else
									v12(
										v8.consoleSelfUpdateSettingTitleText,
										v8.consoleSelfUpdateSettingBodyText,
										v14,
										v8.consoleSelfUpdateSettingButtonText,
										true
									)
								end
							elseif requirement == "ParentalConsent" then
								if FFlagEnablePlayButtonWizardVPCPrologue then
									v21(v27.option.optionValue, v16(v8.askYourParentBodyText))
								else
									v11(
										v8.askYourParentTitleText,
										v8.askYourParentBodyText,
										v8.askYourParentActionButtonText,
										v8.askYourParentCancelButtonText,
										function()
											v21(v27.option.optionValue)
										end,
										onCloseModal,
										onCloseModal
									)
								end
							elseif requirement == "ContentAgeRestrictionVerification" then
								local v28

								if FFlagLuaAppPlayButtonAmpAgeCheckFlow then
									v28 = not pageName and "gameJoinContentMaturityLock"
										or `gameJoinContentMaturityLock-{pageName}`
								end

								local v29

								if FFlagLuaAppPlayButtonAmpAgeCheckFlow then
									v29 = FStringLuaAppPlayButtonAgeCheckAmpNameSpace
								end

								local v30

								if FFlagLuaAppPlayButtonWizardCloseDelay then
									v30 = delayedAmpWizardCompletionCallbackOverride(
										onComplete,
										FIntLuaAppPlayButtonWizardCloseDelayMs
									)
								end

								v9(
									not FFlagLuaAppPlayButtonAmpAgeCheckFlow and "ShouldNotPromptSeventeenPlusSettingVerifications" or FStringLuaAppPlayButtonAgeCheckAmpFeatureName,
									onComplete,
									nil,
									v28,
									nil,
									v29,
									v30
								)
							else
								flaggedMutedError(
									"ExperienceParentalControlsUnknownUpsellRequirement",
									`Unknown requirement {requirement} for ContentAgeRestriction option {v27} on play button click`
								)

								callback(p)
							end

							v22(requirement or "GameLaunch")
						else
							v12(v8.unplayableTitleText, v8.unplayableBodyText, v14, v8.unplayableButtonText, true)

							v22("RestrictedUnplayableOptionNotFound")
						end
					else
						LoggingProtocol.default:logRobloxTelemetryEvent({
							eventName = "ExperienceParentalControlsUpsellUnexpectedContentMaturityRating",
							backends = { LoggingProtocol.TelemetryBackends.Points },
							throttlingPercentage = defineFastInt,
							lastUpdated = { 25, 8, 26 },
							description = "Unexpected content maturity rating for Contextual Parental Controls upsell on play button click"
						}, { LoggingProtocol.default.StandardizedFields.addOsInfo }, {
							eventName = "ExperienceParentalControlsUpsellUnexpectedContentMaturityRating",
							contentMaturityRating = contentMaturityRating,
							universeId = universeId
						})

						callback(p)

						v22("GameLaunch")
					end
				else
					flaggedMutedError(
						"ExperienceParentalControlsUpsellUnknownContentMaturityRating",
						`Unknown content maturity rating {contentMaturityRating} or age restriction setting {contentAgeRestriction} for Contextual Parental Controls upsell on play button click`
					)

					callback(p)

					v22("GameLaunch")
				end
			end, function()
				callback(p)

				v22("GameLaunch")
			end)
		end
	end

	local v26

	if FFlagLuaAppPlayButtonAmpAgeCheckFlow then
		v26 = onComplete
	end

	local v27 = {
		v2,
		universeId,
		callback,
		contentMaturityRating,
		v4,
		v10,
		v9,
		v12,
		v11,
		v21,
		v15,
		onCloseModal,
		v14,
		v26,
		v22,
		v8.unplayableTitleText,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil
	}
	local unplayableBodyText = v8.unplayableBodyText
	local unplayableButtonText = v8.unplayableButtonText
	local askYourParentTitleText = v8.askYourParentTitleText
	local askYourParentBodyText = v8.askYourParentBodyText
	local askYourParentActionButtonText = v8.askYourParentActionButtonText
	local askYourParentCancelButtonText = v8.askYourParentCancelButtonText
	local consoleSelfUpdateSettingTitleText = v8.consoleSelfUpdateSettingTitleText
	local consoleSelfUpdateSettingBodyText = v8.consoleSelfUpdateSettingBodyText
	local consoleSelfUpdateSettingButtonText = v8.consoleSelfUpdateSettingButtonText
	local v28

	if FFlagEnablePlayButtonWizardVPCPrologue then
		v28 = v16
	end

	v27[17], v27[18], v27[19], v27[20], v27[21], v27[22], v27[23], v27[24], v27[25], v27[26], v27[27], v27[28], v27[29] = unplayableBodyText, unplayableButtonText, askYourParentTitleText, askYourParentBodyText, askYourParentActionButtonText, askYourParentCancelButtonText, consoleSelfUpdateSettingTitleText, consoleSelfUpdateSettingBodyText, consoleSelfUpdateSettingButtonText, v23, v24, pageName, v28
	local v29 = useCallback2(fn2, v27)

	if not FFlagLuaAppParentApprovedExperiences then
		v25 = nil
	end

	return v29, v25
end
