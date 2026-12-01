local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SignalsReact")
local MomentsCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/MomentsCommon")

local useSignalState = SignalsReact.useSignalState

require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/FeedTypes")
local immersiveChromeMachine = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/immersiveChromeMachine")
local GetImmersiveChromeStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetImmersiveChromeStore")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Utils/navBarChromeAdapter")
local GetFIntMomentsImmersiveHideAfterAdvances = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/GetFIntMomentsImmersiveHideAfterAdvances")
local GetFIntMomentsImmersiveShownDwellMs = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/GetFIntMomentsImmersiveShownDwellMs")
local GetFIntMomentsImmersiveHiddenCooldownMs = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/GetFIntMomentsImmersiveHiddenCooldownMs")
local GetFFlagMomentsPersistHeaderOnProfilePeek = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/GetFFlagMomentsPersistHeaderOnProfilePeek")
local FFlagMomentsHideNavBarOnScroll = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsHideNavBarOnScroll")

local analytics = MomentsCommon.Analytics
local eventNames = analytics.EventNames
local fireAnalyticsEvent = analytics.fireAnalyticsEvent

local function defaultFireEvent(p2, p3, p4)
	local v5 = if p2 then eventNames.MomentsChromeRestored else eventNames.MomentsChromeAutoHidden
	fireAnalyticsEvent(v5, { trigger = p3, index = tostring(p4) })
end

local function useImmersiveChrome(data)
	local pager = data.pager
	local active = data.active
	local getActiveIsPlaying = data.getActiveIsPlaying
	local getIsScrolling = data.getIsScrolling
	local inputAllowed = data.inputAllowed
	local reducedMotion = data.reducedMotion
	local coveringOverlay = data.coveringOverlay == true

	local navBarChrome = if FFlagMomentsHideNavBarOnScroll then data.navBarChrome else nil
	local getDragTravel = if FFlagMomentsHideNavBarOnScroll then data.getDragTravel else nil

	local v5 = React.useMemo(function()
		return data.store or GetImmersiveChromeStore(false)
	end, {})

	local v6 = data.featureEnabledOverride == nil or data.featureEnabledOverride

	local ref = React.useRef(1)
	local ref2 = React.useRef(v6)
	ref2.current = v6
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

	local v7 = React.useMemo(function()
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
			setChromeVisible = function(p2, p3)
				v5.setChromeVisible(p2)

				local current = if ref4 ~= nil then ref4.current else nil

				if current ~= nil and (p2 or p3 ~= "force") then
					current.setVisible(p2)
				end

				if ref2.current then
					ref3.current(p2, p3, ref.current)
				end
			end
		})
	end, {})

	React.useEffect(function()
		return (Signals.createEffect(function(p2)
			local count = pager.getCount(p2)
			local currentIndex = pager.getCurrentIndex(p2)
			local activeIsPlaying = getActiveIsPlaying(p2)
			local isScrolling = getIsScrolling(p2)
			ref.current = currentIndex

			v7.setCount(count)
			v7.onActiveUpdate(currentIndex, activeIsPlaying, isScrolling)

			if ref5 ~= nil and ref5.current and not isScrolling then
				ref5.current = false
				local current = if ref4 ~= nil then ref4.current else nil

				if current ~= nil and v7.isVisible() then
					current.setVisible(true)
				end
			end
		end))
	end, { pager, getActiveIsPlaying, getIsScrolling, v7 })

	local v8 = useSignalState(v5.getOverlayCovering)

	local v9 = GetFFlagMomentsPersistHeaderOnProfilePeek()
	local v10 = if v9 then coveringOverlay else v8 or coveringOverlay
	local ref6 = React.useRef(false)

	React.useEffect(function()
		if v9 then
			if v8 and not active then
				ref6.current = true
			elseif active then
				ref6.current = false
			end
		end

		local v11 = not active

		if v11 then
			local current = v9 and ref6.current
			v11 = not current
		end

		local v12 = navBarChrome == nil and (not inputAllowed or reducedMotion)
		local v13 = v11 or v12 or not v6
		local setForceShow = v7.setForceShow

		if v13 then
			v13 = not (v8 or coveringOverlay)
		end

		setForceShow(v13)
		v7.setForceHide(v10)
	end, {
		active,
		inputAllowed,
		reducedMotion,
		v6,
		v8,
		coveringOverlay,
		v10,
		v9,
		navBarChrome,
		v7
	})

	React.useEffect(function()
		v5.setRevealHandler(v7.reveal)
		return function()
			v5.setRevealHandler(nil)
		end
	end, { v5, v7 })

	React.useEffect(function()
		return function()
			v5.setChromeVisible(true)
		end
	end, { v5 })

	if FFlagMomentsHideNavBarOnScroll then
		React.useEffect(function()
			if navBarChrome == nil or getDragTravel == nil then
				return nil
			end

			local flag = false
			local v11 = false
			local v12 = 0
			return Signals.createEffect(function(p2)
				local dragTravel = getDragTravel(p2)

				if dragTravel == Vector2.zero then
					flag = false
					v11 = false
				elseif flag then
					if not v11 then
						return
					end

					local v13 = dragTravel.Y - v12
					v12 = dragTravel.Y

					if v13 ~= 0 then
						if ref5 ~= nil then
							ref5.current = true
						end

						navBarChrome.followDrag(v13)
					end
				else
					local x = math.abs(dragTravel.X)
					local y = math.abs(dragTravel.Y)

					if x <= 10 and y <= 10 then
						return
					end

					flag = true
					v11 = dragTravel.Y < 0 and x < y and v7.willHideOnNextAdvance()
					v12 = dragTravel.Y
				end
			end)
		end, { navBarChrome, getDragTravel, v7 })

		local ref7 = React.useRef(active)

		React.useEffect(function()
			local current = ref7.current
			ref7.current = active

			if navBarChrome ~= nil and active and not current then
				v7.reveal()
			end
		end, { active, navBarChrome, v7 })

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
