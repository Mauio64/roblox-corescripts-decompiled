local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local parent = SocialCarousel.Parent

local React = require(parent.React)
local DataHydration = require(parent.DataHydration)
require(parent.DataHydration.FriendsRequests)

local useCarouselVisibility = require(SocialCarousel.Hooks.useCarouselVisibility)
local useFriendRequestPollTrigger = require(SocialCarousel.Hooks.useFriendRequestPollTrigger)

local SharedFlags = require(parent.SharedFlags)
local v

if SharedFlags.FFlagShowRequestsInCarouselForAllUsers then
	v = DataHydration.Presence.PresenceStore.get()
else
	v = nil
end

local function useFriendRequestPresencePolling(current, p, p2, p3)
	local v2 = useCarouselVisibility(#current > 0, p3)

	local ref = React.useRef(current)
	ref.current = current
	useFriendRequestPollTrigger(v2, React.useCallback(function()
		for _, v3 in ref.current do
			v.RefreshPresenceByUserId((tostring(v3.id)))
		end
	end, {}), p, p2)
end

return useFriendRequestPresencePolling
