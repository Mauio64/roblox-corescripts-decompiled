local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AmpUpsell/React")
local useDispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/AmpUpsell/RoactUtils").Hooks.RoactRodux.useDispatch
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/AmpUpsell/SharedFlags")
require("@game/CorePackages/Workspace/Packages/_Workspace/AmpUpsell/AmpUpsell/Common/Types")
local GetFFlagEnableAmpVPCPrologue = require("@game/CorePackages/Workspace/Packages/_Workspace/AmpUpsell/AmpUpsell/Flags/GetFFlagEnableAmpVPCPrologue")
local GetFFlagEnableReusableVPCPrologue = require("@game/CorePackages/Workspace/Packages/_Workspace/AmpUpsell/AmpUpsell/Flags/GetFFlagEnableReusableVPCPrologue")

local function useVpcLauncher()
	local v5 = useDispatch()
	local v6 = game.GameId ~= 0

	return React.useCallback(function(data)
		local request = data.request
		local legacy = data.legacy
		local launchAmpUpsell = nil

		if not v6 and not data.inExperience and SharedFlags.FFlagEnableAmpV2Wizard then
			local appFeaturePolicies = require("@game/CorePackages/Workspace/Packages/_Workspace/AmpUpsell/UniversalAppPolicy").getAppFeaturePolicies()

			if
				appFeaturePolicies.getUseAmpV2WizardForVpc()
				and table.find(appFeaturePolicies.getAmpV2VpcExcludedRequestTypes(), request.requestType) == nil
			then
				local AmpV2Wizard = require("@game/CorePackages/Workspace/Packages/_Workspace/AmpUpsell/AmpV2Wizard")

				if AmpV2Wizard.FFlagAmpV2WizardTerminalOutcome then
					launchAmpUpsell = AmpV2Wizard.launchAmpUpsell
				end
			end
		end

		if launchAmpUpsell then
			local prologueOptions = legacy.prologueOptions
			local v7 = legacy.usePrologue == true and GetFFlagEnableAmpVPCPrologue()

			local config = if v7 and GetFFlagEnableReusableVPCPrologue() and prologueOptions then prologueOptions.config else nil

			local odpEventUniverseId = if prologueOptions then prologueOptions.odpEventUniverseId else nil
			local universeId = if request.requestDetails then request.requestDetails.universeId else nil

			local v8 = SharedFlags.FFlagLuaAppOdpPrologueAnalytics

			if v8 then
				if legacy.entryPointEventCtx == "parentalEntrySettings" then
					v8 = true
				elseif legacy.entryPointEventCtx == "gameJoinContentMaturityLock" then
					if odpEventUniverseId == nil or odpEventUniverseId == "" then
						v8 = not (universeId == nil) and tostring(universeId) ~= ""
					else
						v8 = true
					end
				else
					v8 = false
				end
			end

			return v5(launchAmpUpsell({
				surface = data.surface or "AmpWizardContainer",
				odpEventContext = legacy.entryPointEventCtx,
				odpEventUniverseId = odpEventUniverseId,
				onEvent = function(p2)
					if not v7 or v8 or p2.node ~= "Prologue" or prologueOptions == nil then
						return
					end

					if p2.outcome == "ODP" or p2.outcome == "Remote" then
						if prologueOptions.onConfirm then
							prologueOptions.onConfirm()
						end
					elseif p2.outcome == "Cancel" and prologueOptions.onCancel then
						prologueOptions.onCancel()
					end
				end
			}, {
				flow = {
					name = "VPC",
					props = {
						requestType = request.requestType,
						requestDetails = request.requestDetails
					}
				},
				extraProps = {
					usePrologue = v7,
					prologueCopy = config and (config.titleText ~= nil or config.bodyText ~= nil or config.confirmText ~= nil) and {
						title = config.titleText,
						description = config.bodyText,
						confirmLabel = config.confirmText
					} or nil
				}
			}, true)):andThen(function(p2)
				data.onComplete(p2)
				return p2
			end)
		else
			local function onLegacyComplete(p2, p3)
				if data.popBeforeLegacyCompletion then
					if SharedFlags.FFlagSignalsNavP3Dispatch then
						require("@game/CorePackages/Workspace/Packages/_Workspace/AmpUpsell/RobloxAppNavigation").NavigationCommands.back(true)
					else
						v5(require("@game/CorePackages/Workspace/Packages/_Workspace/AmpUpsell/NavigationRodux").Thunks.NavigateBack(true))
					end
				end

				legacy.completionCallback(p2, p3)
			end

			if data.legacyUseStandalone then
				require("@game/CorePackages/Workspace/Packages/_Workspace/AmpUpsell/AmpUpsell/Components/InExpAmpWizardController").OpenAmpWizardContainerInExp(
					legacy.featureName,
					onLegacyComplete,
					legacy.recourseData,
					legacy.entryPointEventCtx,
					legacy.extraParameters,
					legacy.nameSpace,
					nil,
					nil,
					nil,
					legacy.usePrologue,
					legacy.prologueOptions
				)
			else
				v5(require("@game/CorePackages/Workspace/Packages/_Workspace/AmpUpsell/AmpUpsell/Common/OpenAmpWizardContainer")(
					legacy.featureName,
					onLegacyComplete,
					legacy.recourseData,
					legacy.entryPointEventCtx,
					legacy.extraParameters,
					legacy.nameSpace,
					nil,
					nil,
					nil,
					legacy.usePrologue,
					legacy.prologueOptions
				))
			end
		end
	end, { v5, v6 })
end

return useVpcLauncher
