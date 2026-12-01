local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/React")
local useTopBarHeight = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RobloxAppHooks").useTopBarHeight
local peekViewState = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/PeekView").PeekViewState

local Enums = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Common/Enums")
local useProfileFormFactor = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Hooks/useProfileFormFactor")
local FFlagFixCommunityProfileWideCoverLayout = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Flags/FFlagFixCommunityProfileWideCoverLayout")
local fFlagProfileInspectAvatarSlideIn = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagProfileInspectAvatarSlideIn
local fFlagProfileInspectAvatarShopChip = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagProfileInspectAvatarShopChip
local fFlagProfilePlatformSeededPymk = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagProfilePlatformSeededPymk

local ProfileScrollContext = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Contexts/ProfileScrollContext/ProfileScrollContext")

return function(p2)
	local v5 = useProfileFormFactor()

	local state, setState = React.useState(v5.formFactor == Enums.ProfileFormFactor.PeekView and 0 or 1)
	local setState2, v6

	if fFlagProfileInspectAvatarSlideIn or fFlagProfileInspectAvatarShopChip then
		local state2
		state2, setState2 = React.useState(false)

		v6 = v5.formFactor ~= Enums.ProfileFormFactor.PeekView or (v5.isFullView or state2)
	else
		v6 = nil
		setState2 = nil
	end

	local state2, v7, v8

	if fFlagProfilePlatformSeededPymk then
		local setState3
		state2, setState3 = React.useState(nil)
		v7 = setState3
		v8 = React.useCallback(function()
			v7(function(p3)
				if p3 == peekViewState.Brief then
					return peekViewState.Full
				end

				return p3
			end)
		end, {})
	else
		state2 = nil
		v7 = nil
		v8 = nil
	end

	local state3, setState3 = React.useState(0)
	local v9 = useTopBarHeight()

	local v10 = React.useMemo(function()
		local v11

		if FFlagFixCommunityProfileWideCoverLayout then
			v11 = (v5.isFullView or v5.formFactor == Enums.ProfileFormFactor.Wide) and 0 or v9
		else
			v11 = v5.isFullView and 0 or v9
		end

		if v5.formFactor == Enums.ProfileFormFactor.PeekView and not v5.isFullView then
			v11 += 25
		end

		return (math.max(v11 - state3, 0))
	end, { v9, state3, v5 })

	local useMemo = React.useMemo
	local function fn()
		local v11 = {
			scrollY = v10,
			setAbsoluteYPosition = setState3,
			peekViewOpenPercent = state,
			setPeekViewOpenPercent = setState,
			isPeekViewFullyOpen = nil,
			setIsPeekViewFullyOpen = nil,
			peekViewState = nil,
			setPeekViewState = nil,
			requestFullView = nil
		}
		local v12 = if fFlagProfileInspectAvatarSlideIn or fFlagProfileInspectAvatarShopChip then v6 else nil
		v11.isPeekViewFullyOpen = v12
		local v13 = if fFlagProfileInspectAvatarSlideIn or fFlagProfileInspectAvatarShopChip then setState2 else nil
		v11.setIsPeekViewFullyOpen = v13

		v11.peekViewState = if fFlagProfilePlatformSeededPymk then state2 else nil
		v11.setPeekViewState = if fFlagProfilePlatformSeededPymk then v7 else nil
		v11.requestFullView = if fFlagProfilePlatformSeededPymk then v8 else nil
		return v11
	end

	local v14 = if fFlagProfilePlatformSeededPymk then state2 else nil
	local v15 = if fFlagProfilePlatformSeededPymk then v7 else nil
	local v17 = useMemo(fn, {
		v10,
		setState3,
		state,
		setState,
		v6,
		setState2,
		v14,
		v15,
		if fFlagProfilePlatformSeededPymk then v8 else nil
	})

	return React.createElement(ProfileScrollContext.Provider, { value = v17 }, p2.children)
end
