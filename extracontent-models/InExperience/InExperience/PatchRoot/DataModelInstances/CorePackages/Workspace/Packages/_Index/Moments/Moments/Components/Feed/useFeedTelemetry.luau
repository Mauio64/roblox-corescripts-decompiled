local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local React = require(parent.React)
local Signals = require(parent.Signals)

require(script.Parent.FeedTypes)
local NavigationDestinationType = require(Moments.Enums.NavigationDestinationType)

local FFlagMomentsFixRecommendationImpressionLifecycle = require(Moments.Flags.FFlagMomentsFixRecommendationImpressionLifecycle)
local FFlagMomentsNavigationEvent = require(Moments.Flags.FFlagMomentsNavigationEvent)
local FFlagMomentsEndDwellWhenAppHidden = require(Moments.Flags.FFlagMomentsEndDwellWhenAppHidden)
local SharedFlags = require(parent.SharedFlags)
local FFlagMomentsDeferAvatarPostsHydration = SharedFlags.FFlagMomentsDeferAvatarPostsHydration

local HttpService = game:GetService("HttpService")

local function isAway(current) -- 3 equivalent calls inferred from this helper
	local getIsAway = current.getIsAway
	return getIsAway ~= nil and getIsAway(false)
end

local function mintViewId() -- 3 equivalent calls inferred from this helper
	return HttpService:GenerateGUID(false)
end

local function resolvePagerDestination(current, p: string?, p2: number) -- 1 equivalent call inferred from this helper
	if current == nil or p == nil or current.leftItemId ~= p or current.toIndex ~= p2 then
		return NavigationDestinationType.Unknown
	end

	return current.destination
end

local function useFeedTelemetry(pager, data)
	local active = data.active

	local ref = React.useRef(nil)
	local ref2 = React.useRef(1)
	local ref3 = React.useRef(0)
	local ref4 = React.useRef(nil)
	local ref5 = React.useRef(nil)
	local ref6 = React.useRef(nil)

	local ref7 = React.useRef(data.telemetry)
	ref7.current = data.telemetry
	local ref8 = React.useRef(data.recommendationSource)
	ref8.current = data.recommendationSource
	local ref9 = React.useRef(data.getAttribution)
	ref9.current = data.getAttribution
	local ref10 = React.useRef(data.onItemBecameActive)
	ref10.current = data.onItemBecameActive
	local ref11 = React.useRef(data.onEndStateReached)
	ref11.current = data.onEndStateReached
	local ref12 = React.useRef(data.onViewEnded)
	ref12.current = data.onViewEnded
	local ref13 = React.useRef(data.inactiveDestination)
	ref13.current = data.inactiveDestination

	local ref14 = React.useRef(active)
	ref14.current = active
	local ref15

	if FFlagMomentsEndDwellWhenAppHidden then
		ref15 = React.useRef({ getIsAway = data.getIsAway, pager = pager, visible = true })
	else
		ref15 = nil
	end

	if FFlagMomentsEndDwellWhenAppHidden then
		ref15.current.getIsAway = data.getIsAway
		ref15.current.pager = pager
		ref15.current.visible = data.visible ~= false
	end

	local flushView = React.useCallback(function(p)
		local current = ref.current

		if current == nil then
			return nil
		end

		local current2 = ref3.current

		if ref4.current ~= nil then
			current2 += os.clock() - ref4.current
		end

		local current3 = ref5.current
		ref.current = nil
		ref4.current = nil
		ref3.current = 0
		ref5.current = nil

		if current2 <= 0 then
			return current3
		end

		ref7.current.logView(current, {
			durationSeconds = current2,
			itemPosition = ref2.current,
			recommendationSource = ref8.current
		})

		local current4 = ref12.current

		if FFlagMomentsNavigationEvent and current3 ~= nil and current4 ~= nil then
			current4(current, {
				viewId = current3,
				durationSeconds = current2,
				itemPosition = ref2.current,
				destination = p or NavigationDestinationType.Unknown
			})
		end

		return current3
	end, {})

	React.useEffect(function()
		local effect = Signals.createEffect(function(p)
			local currentItem = pager.getCurrentItem(p)
			local v

			if FFlagMomentsNavigationEvent then
				local current = ref.current

				local current2 = ref6.current
				local v2

				if current ~= nil then
					v2 = current.itemId
				end

				v = resolvePagerDestination(current2, v2, pager.getCurrentIndex(false)) -- inferred equivalent call

				ref6.current = nil
			end

			local current2

			if FFlagMomentsDeferAvatarPostsHydration and currentItem ~= nil then
				current2 = ref9.current(currentItem, p)
				local current = ref.current

				if current ~= nil and current2 ~= nil and current.itemId == current2.itemId then
					return
				end
			end

			flushView(v)

			if currentItem == nil then
				return
			end

			if
				(currentItem.kind == "endState" or currentItem.kind == "caughtUp")
				and ref14.current
				and ref11.current
			then
				ref11.current(pager.getCurrentIndex(false))
			end

			if not FFlagMomentsDeferAvatarPostsHydration then
				current2 = ref9.current(currentItem)
			end

			if current2 == nil then
				return
			end

			ref.current = current2

			ref2.current = pager.getCurrentIndex(false)
			ref3.current = 0
			local current

			if FFlagMomentsNavigationEvent then
				current = mintViewId() -- inferred equivalent call
			end

			ref5.current = current
			local current3

			if ref14.current then
				current3 = os.clock()
			end

			ref4.current = current3

			if FFlagMomentsEndDwellWhenAppHidden and isAway(ref15.current) then -- inferred equivalent call
				ref4.current = nil
				ref15.current.pendingBegin = currentItem
			elseif ref14.current and ref10.current then
				ref10.current(currentItem)
			end
		end)
		return function()
			effect()
			flushView()
		end
	end, { pager, flushView })

	React.useEffect(function()
		if active then
			if FFlagMomentsFixRecommendationImpressionLifecycle and ref.current == nil then
				local currentItem = pager.getCurrentItem(false)

				if currentItem == nil then
					return
				end

				local current = ref9.current(currentItem)

				if current == nil then
					return
				end

				ref.current = current
				ref2.current = pager.getCurrentIndex(false)
				ref3.current = 0
				ref4.current = os.clock()

				if FFlagMomentsEndDwellWhenAppHidden and isAway(ref15.current) then -- inferred equivalent call
					ref4.current = nil
				end

				local current2

				if FFlagMomentsNavigationEvent then
					current2 = mintViewId() -- inferred equivalent call
				end

				ref5.current = current2
			elseif ref.current ~= nil and ref4.current == nil then
				ref4.current = os.clock()

				if FFlagMomentsEndDwellWhenAppHidden and isAway(ref15.current) then -- inferred equivalent call
					ref4.current = nil
				end
			end
		elseif FFlagMomentsFixRecommendationImpressionLifecycle then
			flushView(ref13.current)
		elseif ref4.current ~= nil then
			ref3.current += os.clock() - ref4.current
			ref4.current = nil
		end
	end, { active, pager, flushView })

	if FFlagMomentsEndDwellWhenAppHidden then
		local getIsAway = data.getIsAway

		React.useEffect(function()
			if getIsAway == nil then
				return
			end

			local current = ref15.current
			local function beginView(currentItem) -- 1 equivalent call inferred from this helper
				if ref14.current and current.visible and ref10.current then
					ref10.current(currentItem)
				end
			end
			local function openOnReturn()
				local pendingBegin = current.pendingBegin
				current.pendingBegin = nil

				if ref.current == nil then
					local pager2 = current.pager
					local currentItem = pager2.getCurrentItem(false)

					if currentItem == nil then
						return
					end

					local current2 = ref9.current(currentItem)

					if current2 == nil then
						return
					end

					ref.current = current2
					ref2.current = pager2.getCurrentIndex(false)
					ref3.current = 0
					local current3

					if ref14.current then
						current3 = os.clock()
					end

					ref4.current = current3
					local current4

					if FFlagMomentsNavigationEvent then
						current4 = mintViewId() -- inferred equivalent call
					end

					ref5.current = current4
					beginView(currentItem) -- inferred equivalent call
				else
					if ref4.current == nil and ref14.current then
						ref4.current = os.clock()
					end

					if pendingBegin ~= nil and ref14.current and current.visible and ref10.current then
						ref10.current(pendingBegin)
					end
				end
			end
			local observeAway = require(parent.AppAttention.observeAway)
			return observeAway(getIsAway, {
				onLeave = function()
					flushView(NavigationDestinationType.Exit)
				end,
				onReturn = openOnReturn
			})
		end, { getIsAway })
	end

	return {
		flushView = flushView,
		getViewId = function()
			return ref5.current
		end,
		noteUserStep = function(p: number, toIndex: number)
			local v = toIndex - p

			if v ~= 1 and v ~= -1 then
				ref6.current = nil
				return
			end

			local current = ref.current
			local leftItemId

			if current ~= nil then
				leftItemId = current.itemId
			end

			local destination

			if v == 1 then
				destination = NavigationDestinationType.NextMoment
			else
				destination = NavigationDestinationType.PreviousMoment
			end

			ref6.current = { leftItemId = leftItemId, toIndex = toIndex, destination = destination }
		end
	}
end

return useFeedTelemetry
