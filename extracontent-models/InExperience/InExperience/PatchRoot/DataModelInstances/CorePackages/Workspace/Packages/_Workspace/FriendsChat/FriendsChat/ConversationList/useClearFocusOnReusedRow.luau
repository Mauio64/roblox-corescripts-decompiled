local parent = script:FindFirstAncestor("FriendsChat").Parent

local React = require(parent.React)
local ReactFocusNavigation = require(parent.ReactFocusNavigation)

local FocusNavigationContext = ReactFocusNavigation.FocusNavigationContext

local function noop() end

local function useClearFocusOnReusedRow(p, p2)
	local v = React.useContext(FocusNavigationContext)

	React.useEffect(function()
		if v == nil then
			return nil
		end

		local v2 = v
		local v3 = noop

		local function onFocusChanged(p3)
			if p3 == nil then
				return
			end

			v3()
			v3 = noop
			local current = p.current
			local current2

			if current == nil then
				current2 = nil
			else
				current2 = current.getConversationId(p3)
			end

			if current == nil or current2 == nil then
				return
			end

			p2.current = nil
			v3 = current.onRowReused(p3, function()
				v3()
				v3 = noop
				local value = v2.focusedGuiObject:getValue()

				if value ~= p3 and value ~= nil then
					return
				end

				p2.current = current2

				if value == p3 then
					v2:focusGuiObject(nil, false)
				end
			end)
		end

		local v4 = v2.focusedGuiObject:subscribe(onFocusChanged)
		onFocusChanged(v2.focusedGuiObject:getValue())
		return function()
			v4:unsubscribe()
			v3()
		end
	end, { v, p, p2 })
end

return useClearFocusOnReusedRow
