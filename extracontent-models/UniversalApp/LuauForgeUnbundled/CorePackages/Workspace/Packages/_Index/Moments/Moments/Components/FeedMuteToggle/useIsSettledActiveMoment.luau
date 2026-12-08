local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SignalsReact")

local VerticalPager = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/VerticalPager")
local useFeedOptional = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/FeedContext").useFeedOptional

local function useIsSettledActiveMoment()
	local v5 = VerticalPager.useVerticalPager()
	local item = VerticalPager.usePagerItem().item
	local v6 = useFeedOptional()

	local v7 = React.useMemo(function()
		return Signals.createComputed(function(p2): boolean
			return item ~= nil and v5.store.getCurrentItem(p2) == item
		end)
	end, { v5, item })
	local v8 = SignalsReact.useSignalState(v7)

	if v8 then
		v8 = not (v6 == nil) and v6.isActiveFeed
	end

	return v8
end

return useIsSettledActiveMoment
