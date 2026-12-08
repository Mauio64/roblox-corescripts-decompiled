local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local React = require(parent.React)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)

local VerticalPager = require(Moments.Components.VerticalPager)
local FeedContext = require(Moments.Components.Feed.FeedContext)
local useFeedOptional = FeedContext.useFeedOptional

local function useIsSettledActiveMoment()
	local v = VerticalPager.useVerticalPager()
	local item = VerticalPager.usePagerItem().item
	local v2 = useFeedOptional()

	local v3 = React.useMemo(function()
		return Signals.createComputed(function(p): boolean
			return item ~= nil and v.store.getCurrentItem(p) == item
		end)
	end, { v, item })
	local v4 = SignalsReact.useSignalState(v3)

	if v4 then
		return not (v2 == nil) and v2.isActiveFeed
	end

	return v4
end

return useIsSettledActiveMoment
