local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local parent = ProfilePlatform.Parent

require(ProfilePlatform.Components.CTARow.Types)

local Foundation = require(parent.Foundation)
local IconName = Foundation.Enums.IconName
local ButtonVariant = Foundation.Enums.ButtonVariant

local React = require(parent.React)
local RoactUtils = require(parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useEffectOnce = RoactUtils.Hooks.useEffectOnce

local NavigationRodux = require(parent.NavigationRodux)
local NavigateDown = NavigationRodux.Thunks.NavigateDown
local SharedFlags = require(parent.SharedFlags)
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local navigationCommands

if FFlagSignalsNavP3Dispatch then
	local RobloxAppNavigation = require(parent.RobloxAppNavigation)
	navigationCommands = RobloxAppNavigation.NavigationCommands
else
	navigationCommands = nil
end

local useProfileActions = require(ProfilePlatform.Hooks.useProfileActions)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local Enums = require(ProfilePlatform.Common.Enums)

local SharedFlags2 = require(parent.SharedFlags)
local FFlagEnableProfilePlatformDisabledActions = SharedFlags2.FFlagEnableProfilePlatformDisabledActions
local FFlagEnableCommunityVerificationModal = require(ProfilePlatform.Flags.FFlagEnableCommunityVerificationModal)

local FFlagPortEnableCommunityVerificationModal = require(ProfilePlatform.Flags.FFlagPortEnableCommunityVerificationModal)

local FFlagEnableProfilePlatformDisabledReasonText = require(ProfilePlatform.Flags.FFlagEnableProfilePlatformDisabledReasonText)
local FFlagProfilePlatformAddCurrentlyPlaying = require(ProfilePlatform.Flags.FFlagProfilePlatformAddCurrentlyPlaying)
local SharedFlags3 = require(parent.SharedFlags)
local FFlagJoinabilityCTARefactor = SharedFlags3.FFlagJoinabilityCTARefactor

local DataHydration = require(parent.DataHydration)
local v = DataHydration.Presence.PresenceStore.get()

local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local EventNames = require(ProfilePlatform.Analytics.EventNames)

local function profileMenuItemFromResolvedAction(id, data, p)
	local onActivated = data.onActivated[p]

	if onActivated then
		return {
			id = id,
			displayValue = { icon = data.icon, text = data.text },
			onActivated = onActivated,
			isDisabled = data.isDisabled
		}
	end

	warn("profileMenuItemFromResolvedAction: action not available for profile type", id, p)
	return nil
end

local function contextualMenuItemsFromJsonActions(options, p, profileType)
	local result = {}

	for _, v2 in ipairs(options or {}) do
		local v3 = type(v2) ~= "table" and { v2 } or v2
		local v4 = { items = {} }

		for _, v5 in ipairs(v3) do
			local v6 = p[v5]

			if not v6 then
				continue
			end

			local v7 = profileMenuItemFromResolvedAction(v5, v6, profileType)

			if v7 then
				table.insert(v4.items, v7)
			end
		end

		if #v4.items > 0 then
			table.insert(result, v4)
		end
	end

	return result
end

local function hasJoinExperience(buttons): boolean
	for _, item in buttons do
		if
			item.type == Enums.ProfileActions.JoinExperience
			or FFlagJoinabilityCTARefactor and item.type == Enums.ProfileActions.PlayExperience
		then
			return true
		end
	end

	return false
end

local function useMapJsonToButtonList(p: string)
	local v2 = useDispatch()
	local v3 = useProfileJsonComponent(Enums.Components.Actions) or {}

	local v4 = useProfileActions(Enums.ButtonSurface.Actions)
	local profileType = useProfileWrapperContext().profileType
	local v5 = useProfileAnalyticsContext()

	if FFlagProfilePlatformAddCurrentlyPlaying then
		React.useEffect(function()
			if v3.buttons and hasJoinExperience(v3.buttons) then
				v.RefreshPresenceByUserId(p)
			end
		end, { v3.buttons, v2, p })
	else
		local function fn()
			v.RefreshPresenceByUserId(p)
		end

		useEffectOnce(fn, v3.buttons ~= nil and hasJoinExperience(v3.buttons) and true)
	end

	return (React.useMemo(function()
		local result = {}

		for _, v6 in ipairs(v3.buttons or {}) do
			local v7 = v4[v6.type]

			if v7 then
				local clone = table.clone(v7)
				local contextualMenuItems = contextualMenuItemsFromJsonActions(v6.subActions, v4, profileType)

				if FFlagEnableProfilePlatformDisabledActions and v6.disabledReason then
					if
						FFlagEnableCommunityVerificationModal
						and v6.type == Enums.ProfileActions.JoinCommunity
						and (v6.disabledReason == Enums.DisabledReasons.InsufficientVerificationLevelLow or v6.disabledReason == Enums.DisabledReasons.InsufficientVerificationLevelMedium or v6.disabledReason == Enums.DisabledReasons.InsufficientVerificationLevelHigh)
					then
						local icon

						if FFlagEnableCommunityVerificationModal and FFlagPortEnableCommunityVerificationModal then
							icon = IconName.LockClosed
						end

						clone.icon = icon

						clone.onActivated = {
							[profileType] = function()
								local v8 = {
									name = Enums.Screens.CommunityVerificationModal,
									extraProps = { disabledReason = v6.disabledReason }
								}

								if FFlagSignalsNavP3Dispatch then
									return navigationCommands.down(navigationCommands.fromLegacyPage(v8))
								end

								return v2(NavigateDown(v8))
							end
						}
					else
						clone.isDisabled = true
						local disabledReason

						if FFlagEnableProfilePlatformDisabledReasonText then
							disabledReason = v6.disabledReason
						end

						clone.disabledReason = disabledReason
					end
				end

				local buttonStyle

				if #result == 0 and not clone.isDisabled then
					buttonStyle = clone.variant or ButtonVariant.Emphasis
				else
					buttonStyle = ButtonVariant.Standard
				end

				local menuItem = profileMenuItemFromResolvedAction(v6.type, clone, profileType)

				if menuItem then
					table.insert(result, {
						contextualMenuItems = contextualMenuItems,
						menuItem = menuItem,
						buttonStyle = buttonStyle,
						isLoading = clone.isLoading,
						disabledReason = clone.disabledReason
					})
				end
			else
				warn("useMapJsonToButtonList: unrecognized action type", v6.type)
			end
		end

		local contextualMenuItems = contextualMenuItemsFromJsonActions(v3.contextual, v4, profileType)

		if #contextualMenuItems > 0 then
			table.insert(result, {
				menuItem = {
					id = Enums.ProfileActions.ContextualOverflow,
					displayValue = { icon = IconName.ThreeDotsHorizontal },
					onActivated = function()
						v5.fireAnalyticsEvent(EventNames.ContextualMenuButton)
					end
				},
				contextualMenuItems = contextualMenuItems,
				buttonStyle = ButtonVariant.Standard
			})
		end

		return result
	end, { v3.buttons, v3.contextual, v4, v2, profileType, v5 }))
end

return useMapJsonToButtonList
