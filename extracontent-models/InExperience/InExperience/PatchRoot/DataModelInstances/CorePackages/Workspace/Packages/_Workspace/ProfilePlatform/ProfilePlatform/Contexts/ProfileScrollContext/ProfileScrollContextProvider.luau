local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local parent = ProfilePlatform.Parent
local React = require(parent.React)
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useTopBarHeight = RobloxAppHooks.useTopBarHeight
local PeekView = require(parent.PeekView)
local PeekViewState = PeekView.PeekViewState

local Enums = require(ProfilePlatform.Common.Enums)
local useProfileFormFactor = require(ProfilePlatform.Hooks.useProfileFormFactor)
local FFlagFixCommunityProfileWideCoverLayout = require(ProfilePlatform.Flags.FFlagFixCommunityProfileWideCoverLayout)
local SharedFlags = require(parent.SharedFlags)
local FFlagProfileInspectAvatarSlideIn = SharedFlags.FFlagProfileInspectAvatarSlideIn
local SharedFlags2 = require(parent.SharedFlags)
local FFlagProfileInspectAvatarShopChip = SharedFlags2.FFlagProfileInspectAvatarShopChip
local SharedFlags3 = require(parent.SharedFlags)
local FFlagProfilePlatformSeededPymk = SharedFlags3.FFlagProfilePlatformSeededPymk

local ProfileScrollContext = require(script.Parent.ProfileScrollContext)

return function(p)
	local v = useProfileFormFactor()

	local state, setState = React.useState(v.formFactor == Enums.ProfileFormFactor.PeekView and 0 or 1)
	local setState2, v2

	if FFlagProfileInspectAvatarSlideIn or FFlagProfileInspectAvatarShopChip then
		local state2
		state2, setState2 = React.useState(false)

		v2 = v.formFactor ~= Enums.ProfileFormFactor.PeekView or (v.isFullView or state2)
	else
		v2 = nil
		setState2 = nil
	end

	local state2, v3, v4

	if FFlagProfilePlatformSeededPymk then
		local setState3
		state2, setState3 = React.useState(nil)
		v3 = setState3
		v4 = React.useCallback(function()
			v3(function(p2)
				if p2 == PeekViewState.Brief then
					return PeekViewState.Full
				end

				return p2
			end)
		end, {})
	else
		state2 = nil
		v3 = nil
		v4 = nil
	end

	local state3, setState3 = React.useState(0)
	local v5 = useTopBarHeight()

	local scrollY = React.useMemo(function()
		local v6

		if FFlagFixCommunityProfileWideCoverLayout then
			v6 = (v.isFullView or v.formFactor == Enums.ProfileFormFactor.Wide) and 0 or v5
		else
			v6 = v.isFullView and 0 or v5
		end

		if v.formFactor == Enums.ProfileFormFactor.PeekView and not v.isFullView then
			v6 += 25
		end

		return (math.max(v6 - state3, 0))
	end, { v5, state3, v })

	local useMemo = React.useMemo
	local function fn()
		local v6 = {
			scrollY = scrollY,
			setAbsoluteYPosition = setState3,
			peekViewOpenPercent = state,
			setPeekViewOpenPercent = setState,
			isPeekViewFullyOpen = nil,
			setIsPeekViewFullyOpen = nil,
			peekViewState = nil,
			setPeekViewState = nil,
			requestFullView = nil
		}
		local isPeekViewFullyOpen

		if FFlagProfileInspectAvatarSlideIn or FFlagProfileInspectAvatarShopChip then
			isPeekViewFullyOpen = v2
		end

		v6.isPeekViewFullyOpen = isPeekViewFullyOpen
		local setIsPeekViewFullyOpen

		if FFlagProfileInspectAvatarSlideIn or FFlagProfileInspectAvatarShopChip then
			setIsPeekViewFullyOpen = setState2
		end

		v6.setIsPeekViewFullyOpen = setIsPeekViewFullyOpen
		local peekViewState

		if FFlagProfilePlatformSeededPymk then
			peekViewState = state2
		end

		v6.peekViewState = peekViewState
		local setPeekViewState

		if FFlagProfilePlatformSeededPymk then
			setPeekViewState = v3
		end

		v6.setPeekViewState = setPeekViewState
		local requestFullView

		if FFlagProfilePlatformSeededPymk then
			requestFullView = v4
		end

		v6.requestFullView = requestFullView
		return v6
	end

	local v6

	if FFlagProfilePlatformSeededPymk then
		v6 = state2
	end

	local v7

	if FFlagProfilePlatformSeededPymk then
		v7 = v3
	end

	local v8

	if FFlagProfilePlatformSeededPymk then
		v8 = v4
	end

	local v9 = useMemo(fn, {
		scrollY,
		setState3,
		state,
		setState,
		v2,
		setState2,
		v6,
		v7,
		v8
	})

	return React.createElement(ProfileScrollContext.Provider, { value = v9 }, p.children)
end
