require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Components/CTARow/Types")

local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/Foundation")
local iconName = Foundation.Enums.IconName
local buttonVariant = Foundation.Enums.ButtonVariant

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/React")
local RoactUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RoactUtils")
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useEffectOnce = RoactUtils.Hooks.useEffectOnce

local navigateDown = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/NavigationRodux").Thunks.NavigateDown
local fFlagSignalsNavP3Dispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagSignalsNavP3Dispatch

local navigationCommands = if fFlagSignalsNavP3Dispatch then require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RobloxAppNavigation").NavigationCommands else nil

local useProfileActions = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Hooks/useProfileActions")
local useProfileJsonComponent = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Hooks/useProfileJsonComponent")
local useProfileWrapperContext = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Contexts/useProfileWrapperContext")
local Enums = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Common/Enums")

local fFlagEnableProfilePlatformDisabledActions = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagEnableProfilePlatformDisabledActions
local FFlagEnableCommunityVerificationModal = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Flags/FFlagEnableCommunityVerificationModal")

local FFlagPortEnableCommunityVerificationModal = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Flags/FFlagPortEnableCommunityVerificationModal")

local FFlagEnableProfilePlatformDisabledReasonText = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Flags/FFlagEnableProfilePlatformDisabledReasonText")
local FFlagProfilePlatformAddCurrentlyPlaying = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Flags/FFlagProfilePlatformAddCurrentlyPlaying")
local fFlagJoinabilityCTARefactor = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagJoinabilityCTARefactor

local v5 = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/DataHydration").Presence.PresenceStore.get()

local useProfileAnalyticsContext = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Contexts/useProfileAnalyticsContext")
local EventNames = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Analytics/EventNames")

local function profileMenuItemFromResolvedAction(p2, data, p3)
	local v6 = data.onActivated[p3]

	if v6 then
		return {
			id = p2,
			displayValue = { icon = data.icon, text = data.text },
			onActivated = v6,
			isDisabled = data.isDisabled
		}
	end

	warn("profileMenuItemFromResolvedAction: action not available for profile type", p2, p3)
	return nil
end

local function contextualMenuItemsFromJsonActions(options, p2, profileType)
	local result = {}

	for i, v6 in ipairs(options or {}) do
		local v7 = type(v6) ~= "table" and { v6 } or v6
		local v8 = { items = {} }

		for j, v9 in ipairs(v7) do
			local v10 = p2[v9]

			if not v10 then
				continue
			end

			local v11 = profileMenuItemFromResolvedAction(v9, v10, profileType)

			if v11 then
				table.insert(v8.items, v11)
			end
		end

		if #v8.items > 0 then
			table.insert(result, v8)
		end
	end

	return result
end

local function hasJoinExperience(buttons): boolean
	for k, item in buttons do
		if
			item.type == Enums.ProfileActions.JoinExperience
			or fFlagJoinabilityCTARefactor and item.type == Enums.ProfileActions.PlayExperience
		then
			return true
		end
	end

	return false
end

local function useMapJsonToButtonList(p2)
	local v6 = useDispatch()
	local v7 = useProfileJsonComponent(Enums.Components.Actions) or {}

	local v8 = useProfileActions(Enums.ButtonSurface.Actions)
	local profileType = useProfileWrapperContext().profileType
	local v9 = useProfileAnalyticsContext()

	if FFlagProfilePlatformAddCurrentlyPlaying then
		React.useEffect(function()
			if v7.buttons and hasJoinExperience(v7.buttons) then
				v5.RefreshPresenceByUserId(p2)
			end
		end, { v7.buttons, v6, p2 })
	else
		local function fn()
			v5.RefreshPresenceByUserId(p2)
		end

		useEffectOnce(fn, v7.buttons ~= nil and hasJoinExperience(v7.buttons) and true)
	end

	return (React.useMemo(function()
		local result = {}

		for i, v10 in ipairs(v7.buttons or {}) do
			local v11 = v8[v10.type]

			if v11 then
				local clone = table.clone(v11)
				local v12 = contextualMenuItemsFromJsonActions(v10.subActions, v8, profileType)

				if fFlagEnableProfilePlatformDisabledActions and v10.disabledReason then
					if
						FFlagEnableCommunityVerificationModal
						and v10.type == Enums.ProfileActions.JoinCommunity
						and (v10.disabledReason == Enums.DisabledReasons.InsufficientVerificationLevelLow or v10.disabledReason == Enums.DisabledReasons.InsufficientVerificationLevelMedium or v10.disabledReason == Enums.DisabledReasons.InsufficientVerificationLevelHigh)
					then
						local v13 = if FFlagEnableCommunityVerificationModal and FFlagPortEnableCommunityVerificationModal then iconName.LockClosed else nil
						clone.icon = v13

						clone.onActivated = {
							[profileType] = function()
								local v14 = {
									name = Enums.Screens.CommunityVerificationModal,
									extraProps = { disabledReason = v10.disabledReason }
								}

								if fFlagSignalsNavP3Dispatch then
									return navigationCommands.down(navigationCommands.fromLegacyPage(v14))
								end

								return v6(navigateDown(v14))
							end
						}
					else
						clone.isDisabled = true

						local v13 = if FFlagEnableProfilePlatformDisabledReasonText then v10.disabledReason else nil
						clone.disabledReason = v13
					end
				end

				local v13

				if #result == 0 and not clone.isDisabled then
					v13 = clone.variant or buttonVariant.Emphasis
				else
					v13 = buttonVariant.Standard
				end

				local v14 = profileMenuItemFromResolvedAction(v10.type, clone, profileType)

				if v14 then
					table.insert(result, {
						contextualMenuItems = v12,
						menuItem = v14,
						buttonStyle = v13,
						isLoading = clone.isLoading,
						disabledReason = clone.disabledReason
					})
				end
			else
				warn("useMapJsonToButtonList: unrecognized action type", v10.type)
			end
		end

		local v10 = contextualMenuItemsFromJsonActions(v7.contextual, v8, profileType)

		if #v10 > 0 then
			table.insert(result, {
				menuItem = {
					id = Enums.ProfileActions.ContextualOverflow,
					displayValue = { icon = iconName.ThreeDotsHorizontal },
					onActivated = function()
						v9.fireAnalyticsEvent(EventNames.ContextualMenuButton)
					end
				},
				contextualMenuItems = v10,
				buttonStyle = buttonVariant.Standard
			})
		end

		return result
	end, { v7.buttons, v7.contextual, v8, v6, profileType, v9 }))
end

return useMapJsonToButtonList
