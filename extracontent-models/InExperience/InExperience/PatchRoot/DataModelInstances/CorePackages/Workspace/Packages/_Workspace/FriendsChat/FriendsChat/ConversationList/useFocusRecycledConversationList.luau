local FriendsChat = script:FindFirstAncestor("FriendsChat")
local parent = FriendsChat.Parent
local RunService = game:GetService("RunService")

local React = require(parent.React)
local ReactFocusNavigation = require(parent.ReactFocusNavigation)
local Signals = require(parent.Signals)

local GetFriendsChatNavigationStore = require(FriendsChat.Stores.GetFriendsChatNavigationStore)
local isFocusRequestFresh = require(FriendsChat.Focus.isFocusRequestFresh)
local useClearFocusOnReusedRow = require(script.Parent.useClearFocusOnReusedRow)

local FocusNavigationContext = ReactFocusNavigation.FocusNavigationContext

local function useFocusRecycledConversationList(current: string?, callback)
	local v = React.useContext(FocusNavigationContext)
	local ref = React.useRef(nil)
	local ref2 = React.useRef(current)
	ref2.current = current
	local ref3 = React.useRef(nil)
	useClearFocusOnReusedRow(ref, ref3)

	local ref4 = React.useRef(nil)

	local v2 = React.useCallback(function()
		local current2 = ref.current
		local current3 = ref2.current

		if current2 == nil or current3 == nil then
			return nil
		end

		return current2.findRow(current3)
	end, {})

	React.useEffect(function()
		local friendsChatNavigationStore = GetFriendsChatNavigationStore(false)
		local function getFocused() -- 2 equivalent calls inferred from this helper
			if v == nil then
				return nil
			end

			return (v.focusedGuiObject:getValue())
		end

		local heartbeatConnection = nil
		local function stopWaiting() -- 3 equivalent calls inferred from this helper
			if heartbeatConnection ~= nil then
				heartbeatConnection:Disconnect()
				heartbeatConnection = nil
			end
		end
		local effect = Signals.createEffect(function(p)
			stopWaiting() -- inferred equivalent call
			local conversationListFocusRequestTime = friendsChatNavigationStore.getConversationListFocusRequestTime(p)

			if conversationListFocusRequestTime == nil then
				return
			end

			local current2 = ref4.current
			local focused2

			if current2 == nil or current2.requestTime ~= conversationListFocusRequestTime then
				focused2 = getFocused() -- inferred equivalent call
				ref4.current = {
					requestTime = conversationListFocusRequestTime,
					focused = focused2
				}
			else
				focused2 = current2.focused
			end

			local function tryConsume(): boolean
				local focused = getFocused() -- inferred equivalent call
				local v3 = isFocusRequestFresh(conversationListFocusRequestTime, os.clock(), 5)
					and (focused == nil or focused == focused2)
				local v4

				if v3 then
					v4 = v2()
				end

				if v3 and v4 == nil then
					return false
				end

				if v4 ~= nil then
					callback(v4)
				end

				friendsChatNavigationStore.clearConversationListFocusRequest()
				return true
			end

			if not tryConsume() then
				heartbeatConnection = RunService.Heartbeat:Connect(function()
					if tryConsume() then
						stopWaiting() -- inferred equivalent call
					end
				end)
			end
		end)
		return function()
			effect()
			stopWaiting() -- inferred equivalent call
		end
	end, { v, v2, callback })

	return ref, (React.useCallback(function()
		local current2 = ref.current

		if current2 == nil then
			return {}
		end

		local current3 = ref3.current
		local v3

		if current3 ~= nil then
			v3 = current2.findRow(current3)
		end

		local v4 = v3 or v2()

		if v4 == nil then
			return {}
		end

		return { v4 }
	end, { v2 }))
end

return useFocusRecycledConversationList
