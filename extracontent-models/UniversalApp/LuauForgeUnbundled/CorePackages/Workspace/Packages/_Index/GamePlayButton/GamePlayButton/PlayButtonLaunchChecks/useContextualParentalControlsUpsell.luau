require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/GamePlayButton/PlayButtonTypes")
local FetchGamePlayButtonData = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/GamePlayButton/FetchGamePlayButtonData")
local PlayButtonUpsellBody = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/GamePlayButton/PlayButtonUpsellBody")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/React")
local useDispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/RoactUtils").Hooks.RoactRodux.useDispatch
local useSelector = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/RoactUtils").Hooks.RoactRodux.useSelector
local useRoactService = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/RobloxAppHooks").useRoactService
local roactNetworking = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/RoactServiceTags").RoactNetworking
local appEventIngestService = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/RoactServiceTags").AppEventIngestService
local flaggedMutedError = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/Loggers").flaggedMutedError
local GameHydrationReact = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/GameHydrationReact")
local fetchUserSettingsAndOptions = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/GameDetailRodux").FetchUserSettingsAndOptions
local Dash = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/Dash")
local appPage = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/RobloxAppEnums").AppPage
local navigateDown = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/NavigationRodux").Thunks.NavigateDown
local navigateBack = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/NavigationRodux").Thunks.NavigateBack
local fFlagSignalsNavP3Dispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FFlagSignalsNavP3Dispatch

local navigationCommands = if fFlagSignalsNavP3Dispatch then require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/RobloxAppNavigation").NavigationCommands else nil

local openCloseOnlyInteractiveAlert = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/DiscoveryRouting").OpenCloseOnlyInteractiveAlert
local openPlayButtonUpsellDialog = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/DiscoveryRouting").OpenPlayButtonUpsellDialog
local closeCentralOverlay = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/CentralOverlay").Thunks.CloseCentralOverlay
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/Localization").Hooks.useLocalization
local useAppPolicy = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/UniversalAppPolicy").useAppPolicy
local openAmpWizardContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/AmpUpsell").OpenAmpWizardContainer
local AmpUpsell = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/AmpUpsell")
local authButtonClick = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/AuthAnalytics").Events.authButtonClick
local LoggingProtocol = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/LoggingProtocol")
local playabilityStatusEnum = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/DiscoveryTypes").PlayabilityStatusEnum
local unlockPlayIntent = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/DiscoveryAnalytics").Events.unlockPlayIntent

local delayedAmpWizardCompletionCallbackOverride = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/GamePlayButton/PlayButtonLaunchChecks/delayedAmpWizardCompletionCallbackOverride")

local defineFastInt = game:DefineFastInt("UnknownUpsellErrorEventHundredthsPercent", 0)
local defineFastString = game:DefineFastString(
	"LuaAppUpsellMaturityRatingToSettingMapping",
	"mild=NinePlus,moderate=ThirteenPlus,restricted=SeventeenPlus,unrated=ThirteenPlus"
)

local fFlagLuaAppParentUpsellPolicy = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FFlagLuaAppParentUpsellPolicy
local fFlagLuaAppPlayButtonAmpAgeCheckFlow = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FFlagLuaAppPlayButtonAmpAgeCheckFlow

local fStringLuaAppPlayButtonAgeCheckAmpFeatureName = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FStringLuaAppPlayButtonAgeCheckAmpFeatureName

local fStringLuaAppPlayButtonAgeCheckAmpNameSpace = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FStringLuaAppPlayButtonAgeCheckAmpNameSpace
local fFlagLuaAppVpcUpsellNamespace = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FFlagLuaAppVpcUpsellNamespace

local fStringLuaAppVpcSettingsChangeAmpNameSpace = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FStringLuaAppVpcSettingsChangeAmpNameSpace

local fStringLuaAppVpcAccountManagementAmpNameSpace = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FStringLuaAppVpcAccountManagementAmpNameSpace
local fFlagLuaAppParentApprovedExperiences = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FFlagLuaAppParentApprovedExperiences
local getFFlagEnableAmpWizardVPCNavigationFix = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/AmpUpsell").GetFFlagEnableAmpWizardVPCNavigationFix
local FFlagEnablePlayButtonWizardVPCPrologue = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/GamePlayButton/Flags/FFlagEnablePlayButtonWizardVPCPrologue")
local FFlagLuaAppPlayButtonOdpEventUniverseId = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/GamePlayButton/Flags/FFlagLuaAppPlayButtonOdpEventUniverseId")
local FFlagLuaAppGameJoinVpcUseUfo = require("@game/CorePackages/Workspace/Packages/_Index/GamePlayButton/GamePlayButton/Flags/FFlagLuaAppGameJoinVpcUseUfo")
local fFlagLuaAppPlayButtonWizardCloseDelay = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FFlagLuaAppPlayButtonWizardCloseDelay
local fIntLuaAppPlayButtonWizardCloseDelayMs = require("@game/CorePackages/Workspace/Packages/_Workspace/GamePlayButton/SharedFlags").FIntLuaAppPlayButtonWizardCloseDelayMs

local v5 = {
	SelfUpdateSetting = "SelfUpdateSetting",
	ParentalConsent = "ParentalConsent",
	ContentAgeRestrictionVerification = "ContentAgeRestrictionVerification"
}

local function parseContentMaturityMappingString(value)
	if value == "" then
		return {}
	end

	local v6 = string.split(value, ",")
	local result = {}

	for k, v7 in v6 do
		local v8 = string.split(v7, "=")

		if #v8 == 2 and v8[1] ~= "" and v8[2] ~= "" then
			result[v8[1]] = v8[2]
		else
			error(`Invalid content maturity mapping string {value}`)
		end
	end

	return result
end

local function safeParseContentMaturityMappingString(defineFastString2)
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

local v6 = safeParseContentMaturityMappingString(defineFastString)

return function(p2, callback, pageName)
	local v7 = useRoactService(roactNetworking)
	local v8 = useRoactService(appEventIngestService)
	local v9 = useDispatch()
	local v10 = if FFlagLuaAppGameJoinVpcUseUfo then AmpUpsell.useVpcLauncher() else nil

	local v11 = useSelector(function(p3)
		local ageRecommendation = p3.AgeRecommendations[p2]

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

	local v12 = GameHydrationReact.useGameInfo(p2)
	local contentMaturity = v12 and v12.contentMaturity

	local v13 = v11 or contentMaturity

	local v14 = useLocalization({
		unplayableTitleText = "Feature.ExperienceDetails.RestrictedUnplayableModal.Label.Title",
		unplayableBodyText = "Feature.ExperienceDetails.RestrictedUnplayableModal.Label.Body",
		unplayableButtonText = "Feature.ExperienceDetails.RestrictedUnplayableModal.Action.Ok",
		askYourParentTitleText = "Feature.ExperienceDetails.AskYourParentModal.Label.Title",
		askYourParentBodyText = "Feature.ExperienceDetails.AskYourParentModal.Label.Body",
		askYourParentToAllowGameBodyText = fFlagLuaAppParentApprovedExperiences and "Feature.ExperienceDetails.AskYourParentToAllowGameModal.Label.Body" or nil,
		askYourParentActionButtonText = "Feature.ExperienceDetails.AskYourParentModal.Action.AskNow",
		askYourParentCancelButtonText = "Feature.ExperienceDetails.AskYourParentModal.Action.Cancel",
		consoleSelfUpdateSettingTitleText = "Feature.ExperienceDetails.UpdateMaturitySettingModal.Console.Label.Title",
		consoleSelfUpdateSettingBodyText = "Feature.ExperienceDetails.UpdateMaturitySettingModal.Console.Label.Body",
		consoleSelfUpdateSettingButtonText = "Feature.ExperienceDetails.UpdateMaturitySettingModal.Console.Action.Ok"
	})

	local v15 = React.useCallback(function(p3, p4, p5, p6, p7, p8, p9, p10)
		if not fFlagLuaAppPlayButtonAmpAgeCheckFlow then
			p7 = nil
		end

		if not (fFlagLuaAppPlayButtonAmpAgeCheckFlow or fFlagLuaAppVpcUpsellNamespace) then
			p8 = nil
		end

		if not fFlagLuaAppPlayButtonWizardCloseDelay then
			p9 = nil
		end

		local v20 = FFlagEnablePlayButtonWizardVPCPrologue and p10 and true or nil

		if not FFlagEnablePlayButtonWizardVPCPrologue then
			p10 = nil
		end

		v9(openAmpWizardContainer(p3, p4, p5, p6, p7, p8, nil, nil, p9, v20, p10))
	end, { v9 })

	local v16 = React.useCallback(function(p3, p4, onCloseModal, onCancelled)
		local v17 = {
			name = appPage.AccountSettingsUpsell,
			extraProps = {
				featureName = p3,
				localizationStrings = p4,
				onCloseModal = onCloseModal,
				onCancelled = onCancelled
			}
		}

		if fFlagSignalsNavP3Dispatch then
			navigationCommands.down(navigationCommands.fromLegacyPage(v17), true)
		else
			v9(navigateDown(v17, true))
		end
	end, { v9 })

	local v17 = React.useCallback(function(p3, p4, p5, p6, p7, p8, p9)
		v9(openPlayButtonUpsellDialog(p3, p4, p5, p6, p7, p8, p9))
	end, { v9 })

	local v18 = React.useCallback(function(p3, p4, p5, p6, p7)
		v9(openCloseOnlyInteractiveAlert(p3, p4, p5, p6, p7))
	end, { v9 })

	local v19 = React.useCallback(function()
		if fFlagSignalsNavP3Dispatch then
			navigationCommands.back(true)
		else
			v9(navigateBack(true))
		end
	end, { v9 })

	local v20 = React.useCallback(function()
		v9(closeCentralOverlay())
	end, { v9 })

	local v21 = React.useCallback(function()
		v9(FetchGamePlayButtonData.Fetch(v7, p2, true))
	end, { v9, v7, p2 })

	local v22 = React.useCallback(function()
		v19()

		v21()
	end, { v19, v21 })

	local v23 = React.useCallback(function()
		v20()

		authButtonClick("gameJoinContentMaturityLock", "cancelAskParent")

		v21()
	end, { v20, v21 })
	local v24

	if FFlagEnablePlayButtonWizardVPCPrologue then
		local function fn(p3)
			local v26 = {
				titleText = v14.askYourParentTitleText,
				bodyText = 0,
				bodyContent = 0,
				confirmText = 0,
				cancelText = 0,
				cancelFirst = true,
				dialogSize = "Medium",
				hasBackdrop = true,
				onCloseCancels = true
			}
			local v27 = if FFlagLuaAppGameJoinVpcUseUfo or fFlagLuaAppVpcUpsellNamespace then p3 else nil
			v26.bodyText = v27

			v26.bodyContent = React.createElement(PlayButtonUpsellBody, {
				bodyText = p3,
				onCloseModal = v23
			})

			v26.confirmText = v14.askYourParentActionButtonText
			v26.cancelText = v14.askYourParentCancelButtonText
			return {
				config = v26,
				onConfirm = function()
					authButtonClick("gameJoinContentMaturityLock", "askParent")
				end,
				onCancel = function()
					authButtonClick("gameJoinContentMaturityLock", "cancelAskParent")
				end,
				odpEventUniverseId = if FFlagLuaAppPlayButtonOdpEventUniverseId then p2 else nil
			}
		end

		v24 = React.useCallback(fn, {
			v14.askYourParentTitleText,
			v14.askYourParentActionButtonText,
			v14.askYourParentCancelButtonText,
			v23,
			if FFlagLuaAppPlayButtonOdpEventUniverseId then p2 else nil
		})
	else
		v24 = nil
	end

	local useCallback = React.useCallback
	local function fn(p3, p4)
		v20()

		if not FFlagEnablePlayButtonWizardVPCPrologue then
			authButtonClick("gameJoinContentMaturityLock", "askParent")
		end

		local v25 = fFlagLuaAppParentApprovedExperiences
		local v26 = v25 and "CanApproveExperience" or "CanChangeSetting"
		local v27

		if fFlagLuaAppVpcUpsellNamespace then
			if v25 then
				v27 = fStringLuaAppVpcAccountManagementAmpNameSpace
			else
				v27 = fStringLuaAppVpcSettingsChangeAmpNameSpace
			end
		end

		local v28 = v25 and {
				universeId = p2,
				experienceManagementAction = "Approve"
			}
			or { contentAgeRestriction = p3 }
		local v29 = if getFFlagEnableAmpWizardVPCNavigationFix() then v21 else v19

		if not FFlagEnablePlayButtonWizardVPCPrologue then
			p4 = nil
		end

		if v10 then
			v10({
				request = {
					requestType = v25 and "ManageExperience" or "UpdateUserSetting",
					requestDetails = v28
				},
				legacy = {
					featureName = v26,
					nameSpace = v27,
					recourseData = v28,
					entryPointEventCtx = "gameJoinContentMaturityLock",
					completionCallback = v29,
					usePrologue = p4 and true or nil,
					prologueOptions = p4
				},
				onComplete = v21
			})
		else
			v15(v26, v29, v28, "gameJoinContentMaturityLock", nil, v27, nil, p4)
		end
	end

	local v26 = if getFFlagEnableAmpWizardVPCNavigationFix() then v21 else nil
	local v27 = if not getFFlagEnableAmpWizardVPCNavigationFix() then v19 else nil
	local v28 = if FFlagLuaAppGameJoinVpcUseUfo then v21 else nil
	local v29 = if fFlagLuaAppParentApprovedExperiences or FFlagEnablePlayButtonWizardVPCPrologue and FFlagLuaAppPlayButtonOdpEventUniverseId then p2 else nil
	local v30 = useCallback(fn, { v15, v26, v27, v20, v10, v28, v29 })

	local v31 = React.useCallback(function(p3, p4)
		local v34 = {
			universeId = p2,
			upsellName = p3,
			playabilityStatus = 0,
			pageName = 0
		}

		local v35 = if fFlagLuaAppParentApprovedExperiences then p4 or playabilityStatusEnum.ContextualPlayabilityAgeRecommendationParentalControls else playabilityStatusEnum.ContextualPlayabilityAgeRecommendationParentalControls
		v34.playabilityStatus = v35

		v34.pageName = pageName
		unlockPlayIntent(v8, v34)
	end, { v8, p2, pageName })
	local v32

	if fFlagLuaAppParentUpsellPolicy then
		v32 = useAppPolicy(function(p3)
			return p3.getShouldShowVpcPlayButtonUpsells()
		end)
	else
		v32 = nil
	end

	local v33 = useAppPolicy(function(p3)
		return p3.getWebViewSupport()
	end)
	local v34

	if fFlagLuaAppParentApprovedExperiences then
		local function fn2(p3)
			if fFlagLuaAppParentUpsellPolicy and not v32 then
				callback(p3)

				v31("GameLaunch", playabilityStatusEnum.ContextualPlayabilityRequireParentApproval)
			else
				if FFlagEnablePlayButtonWizardVPCPrologue then
					v30(nil, v24(v14.askYourParentToAllowGameBodyText))
				else
					v17(
						v14.askYourParentTitleText,
						v14.askYourParentToAllowGameBodyText,
						v14.askYourParentActionButtonText,
						v14.askYourParentCancelButtonText,
						v30,
						v23,
						v23
					)
				end

				v31(
					"ParentApprovedExperience",
					playabilityStatusEnum.ContextualPlayabilityRequireParentApproval
				)
			end
		end

		v34 = React.useCallback(fn2, {
			v17,
			v30,
			v23,
			v31,
			callback,
			v32,
			v14.askYourParentTitleText,
			v14.askYourParentToAllowGameBodyText,
			v14.askYourParentActionButtonText,
			v14.askYourParentCancelButtonText,
			if FFlagEnablePlayButtonWizardVPCPrologue then v24 else nil
		})
	end

	local function fn2(p3)
		if fFlagLuaAppParentUpsellPolicy and not v32 then
			callback(p3)

			v31("GameLaunch")
		else
			fetchUserSettingsAndOptions(v7):andThen(function(p4)
				local contentAgeRestriction = p4.contentAgeRestriction

				if contentAgeRestriction and v13 then
					assert(v13, "Content maturity rating must be present to show correct upsell")

					if v6[v13] then
						local v35 = v6[v13]

						local v36 = Dash.find(contentAgeRestriction.options, function(p5)
							return p5 and p5.option and p5.option.optionValue == v35 and true or false
						end)

						if v36 then
							local requirement = v36.requirement

							if requirement == "SelfUpdateSetting" then
								if v33 then
									v16(
										"gameJoinContentMaturityLock",
										{
											title = "Feature.ExperienceDetails.UpdateMaturitySettingModal.Label.Title",
											message = "Feature.ExperienceDetails.UpdateMaturitySettingModal.Label.Body",
											buttonCancel = "Feature.ExperienceDetails.UpdateMaturitySettingModal.Action.Cancel",
											buttonSettings = "Feature.ExperienceDetails.UpdateMaturitySettingModal.Action.GoToSettings"
										},
										v22,
										v22
									)
								else
									v18(
										v14.consoleSelfUpdateSettingTitleText,
										v14.consoleSelfUpdateSettingBodyText,
										v20,
										v14.consoleSelfUpdateSettingButtonText,
										true
									)
								end
							elseif requirement == "ParentalConsent" then
								if FFlagEnablePlayButtonWizardVPCPrologue then
									v30(v36.option.optionValue, v24(v14.askYourParentBodyText))
								else
									v17(
										v14.askYourParentTitleText,
										v14.askYourParentBodyText,
										v14.askYourParentActionButtonText,
										v14.askYourParentCancelButtonText,
										function()
											v30(v36.option.optionValue)
										end,
										v23,
										v23
									)
								end
							elseif requirement == "ContentAgeRestrictionVerification" then
								local v41

								if fFlagLuaAppPlayButtonAmpAgeCheckFlow then
									v41 = not pageName and "gameJoinContentMaturityLock"
										or `gameJoinContentMaturityLock-{pageName}`
								end

								local v43

								if fFlagLuaAppPlayButtonAmpAgeCheckFlow then
									v43 = fStringLuaAppPlayButtonAgeCheckAmpNameSpace
								end

								local v44 = if fFlagLuaAppPlayButtonWizardCloseDelay then delayedAmpWizardCompletionCallbackOverride(v21, fIntLuaAppPlayButtonWizardCloseDelayMs) else nil
								v15(
									not fFlagLuaAppPlayButtonAmpAgeCheckFlow and "ShouldNotPromptSeventeenPlusSettingVerifications" or fStringLuaAppPlayButtonAgeCheckAmpFeatureName,
									v21,
									nil,
									v41,
									nil,
									v43,
									v44
								)
							else
								flaggedMutedError(
									"ExperienceParentalControlsUnknownUpsellRequirement",
									`Unknown requirement {requirement} for ContentAgeRestriction option {v36} on play button click`
								)

								callback(p3)
							end

							v31(requirement or "GameLaunch")
						else
							v18(
								v14.unplayableTitleText,
								v14.unplayableBodyText,
								v20,
								v14.unplayableButtonText,
								true
							)

							v31("RestrictedUnplayableOptionNotFound")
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
							contentMaturityRating = v13,
							universeId = p2
						})

						callback(p3)

						v31("GameLaunch")
					end
				else
					flaggedMutedError(
						"ExperienceParentalControlsUpsellUnknownContentMaturityRating",
						`Unknown content maturity rating {v13} or age restriction setting {contentAgeRestriction} for Contextual Parental Controls upsell on play button click`
					)

					callback(p3)

					v31("GameLaunch")
				end
			end, function()
				callback(p3)

				v31("GameLaunch")
			end)
		end
	end

	local v39 = React.useCallback(fn2, {
		v7,
		p2,
		callback,
		v13,
		v9,
		v16,
		v15,
		v18,
		v17,
		v30,
		v22,
		v23,
		v20,
		if fFlagLuaAppPlayButtonAmpAgeCheckFlow then v21 else nil,
		v31,
		v14.unplayableTitleText,
		v14.unplayableBodyText,
		v14.unplayableButtonText,
		v14.askYourParentTitleText,
		v14.askYourParentBodyText,
		v14.askYourParentActionButtonText,
		v14.askYourParentCancelButtonText,
		v14.consoleSelfUpdateSettingTitleText,
		v14.consoleSelfUpdateSettingBodyText,
		v14.consoleSelfUpdateSettingButtonText,
		v32,
		v33,
		pageName,
		if FFlagEnablePlayButtonWizardVPCPrologue then v24 else nil
	})

	if not fFlagLuaAppParentApprovedExperiences then
		v34 = nil
	end

	return v39, v34
end
