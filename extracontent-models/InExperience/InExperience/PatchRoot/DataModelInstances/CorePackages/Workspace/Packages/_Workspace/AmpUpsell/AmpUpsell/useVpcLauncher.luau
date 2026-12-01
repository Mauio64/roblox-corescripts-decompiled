local parent = script.Parent
local parent2 = parent.Parent

local React = require(parent2.React)
local RoactUtils = require(parent2.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local SharedFlags = require(parent2.SharedFlags)
require(parent.Common.Types)
local GetFFlagEnableAmpVPCPrologue = require(parent.Flags.GetFFlagEnableAmpVPCPrologue)
local GetFFlagEnableReusableVPCPrologue = require(parent.Flags.GetFFlagEnableReusableVPCPrologue)

local function useVpcLauncher()
	local v = useDispatch()
	local v2 = game.GameId ~= 0

	return React.useCallback(function(data)
		local request = data.request
		local legacy = data.legacy
		local launchAmpUpsell = nil

		if not v2 and not data.inExperience and SharedFlags.FFlagEnableAmpV2Wizard then
			local UniversalAppPolicy = require(parent2.UniversalAppPolicy)
			local appFeaturePolicies = UniversalAppPolicy.getAppFeaturePolicies()

			if
				appFeaturePolicies.getUseAmpV2WizardForVpc()
				and table.find(appFeaturePolicies.getAmpV2VpcExcludedRequestTypes(), request.requestType) == nil
			then
				local AmpV2Wizard = require(parent2.AmpV2Wizard)

				if AmpV2Wizard.FFlagAmpV2WizardTerminalOutcome then
					launchAmpUpsell = AmpV2Wizard.launchAmpUpsell
				end
			end
		end

		if launchAmpUpsell then
			local prologueOptions = legacy.prologueOptions
			local usePrologue

			if legacy.usePrologue == true then
				usePrologue = GetFFlagEnableAmpVPCPrologue()
			else
				usePrologue = false
			end

			local config

			if usePrologue and GetFFlagEnableReusableVPCPrologue() and prologueOptions then
				config = prologueOptions.config
			end

			local odpEventUniverseId

			if prologueOptions then
				odpEventUniverseId = prologueOptions.odpEventUniverseId
			end

			local universeId

			if request.requestDetails then
				universeId = request.requestDetails.universeId
			end

			local v3 = SharedFlags.FFlagLuaAppOdpPrologueAnalytics

			if v3 then
				if legacy.entryPointEventCtx == "parentalEntrySettings" then
					v3 = true
				elseif legacy.entryPointEventCtx == "gameJoinContentMaturityLock" then
					if odpEventUniverseId == nil or odpEventUniverseId == "" then
						if universeId == nil then
							v3 = false
						else
							v3 = tostring(universeId) ~= ""
						end
					else
						v3 = true
					end
				else
					v3 = false
				end
			end

			return v(launchAmpUpsell({
				surface = data.surface or "AmpWizardContainer",
				odpEventContext = legacy.entryPointEventCtx,
				odpEventUniverseId = odpEventUniverseId,
				onEvent = function(p)
					if not usePrologue or v3 or p.node ~= "Prologue" or prologueOptions == nil then
						return
					end

					if p.outcome == "ODP" or p.outcome == "Remote" then
						if prologueOptions.onConfirm then
							prologueOptions.onConfirm()
						end
					elseif p.outcome == "Cancel" and prologueOptions.onCancel then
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
					usePrologue = usePrologue,
					prologueCopy = config and (config.titleText ~= nil or config.bodyText ~= nil or config.confirmText ~= nil) and {
						title = config.titleText,
						description = config.bodyText,
						confirmLabel = config.confirmText
					} or nil
				}
			}, true)):andThen(function(p)
				data.onComplete(p)
				return p
			end)
		else
			local function onLegacyComplete(p, p2)
				if data.popBeforeLegacyCompletion then
					if SharedFlags.FFlagSignalsNavP3Dispatch then
						local RobloxAppNavigation = require(parent2.RobloxAppNavigation)
						RobloxAppNavigation.NavigationCommands.back(true)
					else
						local NavigationRodux = require(parent2.NavigationRodux)
						v(NavigationRodux.Thunks.NavigateBack(true))
					end
				end

				legacy.completionCallback(p, p2)
			end

			if data.legacyUseStandalone then
				local InExpAmpWizardController = require(parent.Components.InExpAmpWizardController)
				InExpAmpWizardController.OpenAmpWizardContainerInExp(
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
				local OpenAmpWizardContainer = require(parent.Common.OpenAmpWizardContainer)
				v(OpenAmpWizardContainer(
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
	end, { v, v2 })
end

return useVpcLauncher
