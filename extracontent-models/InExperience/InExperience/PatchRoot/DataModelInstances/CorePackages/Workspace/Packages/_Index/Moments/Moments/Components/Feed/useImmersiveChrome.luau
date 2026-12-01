local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local React = require(parent.React)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local MomentsCommon = require(parent.MomentsCommon)

local useSignalState = SignalsReact.useSignalState

require(script.Parent.FeedTypes)
local immersiveChromeMachine = require(script.Parent.immersiveChromeMachine)
local GetImmersiveChromeStore = require(Moments.Stores.GetImmersiveChromeStore)
require(Moments.Utils.navBarChromeAdapter)
local GetFIntMomentsImmersiveHideAfterAdvances = require(Moments.Flags.GetFIntMomentsImmersiveHideAfterAdvances)
local GetFIntMomentsImmersiveShownDwellMs = require(Moments.Flags.GetFIntMomentsImmersiveShownDwellMs)
local GetFIntMomentsImmersiveHiddenCooldownMs = require(Moments.Flags.GetFIntMomentsImmersiveHiddenCooldownMs)
local GetFFlagMomentsPersistHeaderOnProfilePeek = require(Moments.Flags.GetFFlagMomentsPersistHeaderOnProfilePeek)
local FFlagMomentsHideNavBarOnScroll = require(Moments.Flags.FFlagMomentsHideNavBarOnScroll)

local Analytics = MomentsCommon.Analytics
local EventNames = Analytics.EventNames
local fireAnalyticsEvent = Analytics.fireAnalyticsEvent

local function defaultFireEvent(flag: boolean, trigger, p: number)
	local v

	if flag then
		v = EventNames.MomentsChromeRestored
	else
		v = EventNames.MomentsChromeAutoHidden
	end

	fireAnalyticsEvent(v, { trigger = trigger, index = tostring(p) })
end

local function useImmersiveChrome(data)
	local pager = data.pager
	local active = data.active
	local getActiveIsPlaying = data.getActiveIsPlaying
	local getIsScrolling = data.getIsScrolling
	local inputAllowed = data.inputAllowed
	local reducedMotion = data.reducedMotion
	local coveringOverlay = data.coveringOverlay == true
	local navBarChrome

	if FFlagMomentsHideNavBarOnScroll then
		navBarChrome = data.navBarChrome
	else
		navBarChrome = nil
	end

	local getDragTravel

	if FFlagMomentsHideNavBarOnScroll then
		getDragTravel = data.getDragTravel
	else
		getDragTravel = nil
	end

	local v = React.useMemo(function()
		return data.store or GetImmersiveChromeStore(false)
	end, {})

	local current2 = data.featureEnabledOverride == nil or data.featureEnabledOverride

	local ref = React.useRef(1)
	local ref2 = React.useRef(current2)
	ref2.current = current2
	local ref3 = React.useRef(data.fireEvent or defaultFireEvent)
	ref3.current = data.fireEvent or defaultFireEvent
	local ref4, ref5

	if FFlagMomentsHideNavBarOnScroll then
		ref4 = React.useRef(navBarChrome)

		ref5 = React.useRef(false)
	else
		ref4 = nil
		ref5 = nil
	end

	if ref4 ~= nil then
		ref4.current = navBarChrome
	end

	local v2 = React.useMemo(function()
		local config = data.config or {
			hideAfterAdvances = data.hideAfterAdvances or GetFIntMomentsImmersiveHideAfterAdvances(),
			shownDwellMs = GetFIntMomentsImmersiveShownDwellMs(),
			hiddenCooldownMs = GetFIntMomentsImmersiveHiddenCooldownMs()
		}

		if navBarChrome ~= nil then
			config = table.clone(config)
			config.hideAwayFromPausedItem = true
		end

		local now = data.now or function()
			return os.clock() * 1000
		end

		return immersiveChromeMachine(config, {
			now = now,
			setChromeVisible = function(flag: boolean, p)
				v.setChromeVisible(flag)
				local current

				if ref4 ~= nil then
					current = ref4.current
				end

				if current ~= nil and (flag or p ~= "force") then
					current.setVisible(flag)
				end

				if ref2.current then
					ref3.current(flag, p, ref.current)
				end
			end
		})
	end, {})

	React.useEffect(function()
		return (Signals.createEffect(function(p)
			local count = pager.getCount(p)
			local currentIndex = pager.getCurrentIndex(p)
			local activeIsPlaying = getActiveIsPlaying(p)
			local isScrolling = getIsScrolling(p)
			ref.current = currentIndex

			v2.setCount(count)
			v2.onActiveUpdate(currentIndex, activeIsPlaying, isScrolling)

			if ref5 ~= nil and ref5.current and not isScrolling then
				ref5.current = false
				local current

				if ref4 ~= nil then
					current = ref4.current
				end

				if current ~= nil and v2.isVisible() then
					current.setVisible(true)
				end
			end
		end))
	end, { pager, getActiveIsPlaying, getIsScrolling, v2 })

	local v3 = useSignalState(v.getOverlayCovering)

	local fFlagMomentsPersistHeaderOnProfilePeek = GetFFlagMomentsPersistHeaderOnProfilePeek()
	local v4

	if fFlagMomentsPersistHeaderOnProfilePeek then
		v4 = coveringOverlay
	else
		v4 = v3 or coveringOverlay
	end

	local ref6 = React.useRef(false)

	React.useEffect(function()
		if fFlagMomentsPersistHeaderOnProfilePeek then
			if v3 and not active then
				ref6.current = true
			elseif active then
				ref6.current = false
			end
		end

		local v5 = not active

		if v5 then
			local current = fFlagMomentsPersistHeaderOnProfilePeek and ref6.current
			v5 = not current
		end

		local v6 = navBarChrome == nil and (not inputAllowed or reducedMotion)
		local v7 = v5 or v6 or not current2
		local setForceShow = v2.setForceShow

		if v7 then
			v7 = not (v3 or coveringOverlay)
		end

		setForceShow(v7)
		v2.setForceHide(v4)
	end, {
		active,
		inputAllowed,
		reducedMotion,
		current2,
		v3,
		coveringOverlay,
		v4,
		fFlagMomentsPersistHeaderOnProfilePeek,
		navBarChrome,
		v2
	})

	React.useEffect(function()
		v.setRevealHandler(v2.reveal)
		return function()
			v.setRevealHandler(nil)
		end
	end, { v, v2 })

	React.useEffect(function()
		return function()
			v.setChromeVisible(true)
		end
	end, { v })

	if FFlagMomentsHideNavBarOnScroll then
		React.useEffect(function()
			if navBarChrome == nil or getDragTravel == nil then
				return nil
			end

			local flag = false
			local v5 = false
			local v6 = 0
			return Signals.createEffect(function(p)
				local dragTravel = getDragTravel(p)

				if dragTravel == Vector2.zero then
					flag = false
					v5 = false
				elseif flag then
					if not v5 then
						return
					end

					local v7 = dragTravel.Y - v6
					v6 = dragTravel.Y

					if v7 ~= 0 then
						if ref5 ~= nil then
							ref5.current = true
						end

						navBarChrome.followDrag(v7)
					end
				else
					local x = math.abs(dragTravel.X)
					local y = math.abs(dragTravel.Y)

					if x <= 10 and y <= 10 then
						return
					end

					flag = true
					v5 = dragTravel.Y < 0 and x < y and v2.willHideOnNextAdvance()
					v6 = dragTravel.Y
				end
			end)
		end, { navBarChrome, getDragTravel, v2 })

		local ref7 = React.useRef(active)

		React.useEffect(function()
			local current = ref7.current
			ref7.current = active

			if navBarChrome ~= nil and active and not current then
				v2.reveal()
			end
		end, { active, navBarChrome, v2 })

		React.useEffect(function()
			if navBarChrome == nil then
				return nil
			end

			return function()
				navBarChrome.dispose()
			end
		end, { navBarChrome })
	end
end

return useImmersiveChrome
