local React = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/React")
require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Common/Types")
local Constants = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Common/Constants")
local ClientCtaRegistry = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Cta/ClientCtaRegistry")
local useFriendingHandlers = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Hooks/useFriendingHandlers")

local function fn() end

local function useRowCtaFromClientActions(data)
	local v5 = useFriendingHandlers({
		showToast = data.showToast,
		friendshipOriginSourceType = data.friendshipOriginSourceType
	})

	local userId = data.userId
	local state, setState = React.useState({})
	local ref = React.useRef({})
	local ref2 = React.useRef(true)
	React.useEffect(function()
		ref2.current = true
		return function()
			ref2.current = false
		end
	end, {})

	local v6 = state[userId]
	local primaryClientAction = data.primaryClientAction
	local secondaryClientAction = data.secondaryClientAction
	local onClientActionSuccess = data.onClientActionSuccess

	return React.useMemo(function()
		local function setInFlightAction(p2, p3)
			setState(function(p4)
				local clone = table.clone(p4)
				clone[p2] = p3
				return clone
			end)
		end

		local function runAction(p2)
			local handlerKey = ClientCtaRegistry[p2].handlerKey
			local v7 = if handlerKey then v5[handlerKey] else nil

			if ref.current[userId] or not v7 then
				return
			end

			local v8 = userId
			ref.current[v8] = true
			setState(function(p3)
				local clone = table.clone(p3)
				clone[v8] = p2
				return clone
			end)

			v7(v8, function()
				if onClientActionSuccess then
					onClientActionSuccess(p2)
				end
			end):finally(function()
				ref.current[v8] = nil

				if ref2.current then
					local v9 = v8
					local v10 = nil
					setState(function(p3)
						local clone = table.clone(p3)
						clone[v9] = v10
						return clone
					end)
				end
			end)
		end

		local function buildCta(p2)
			local v7 = if p2 then ClientCtaRegistry[p2] else nil

			if p2 == nil or v7 == nil then
				return nil
			end

			local v8 = not (v6 == nil) and v6 ~= p2
			local v9 = {
				type = v7.buttonType,
				icon = v7.icon,
				onActivated = 0,
				isDisabled = 0,
				isLoading = 0,
				minWidth = 0,
				maxWidth = 0
			}
			local v10

			if v7.isDisabled then
				v10 = fn
			else
				v10 = function()
					runAction(p2)
				end
			end

			v9.onActivated = v10

			v9.isDisabled = (v7.isDisabled or v8) and true or nil
			v9.isLoading = v6 == p2 or nil
			v9.minWidth = Constants.DEFAULT_PRIMARY_CTA_MIN_WIDTH
			v9.maxWidth = Constants.DEFAULT_PRIMARY_CTA_MAX_WIDTH
			return v9
		end

		return {
			primaryCta = buildCta(primaryClientAction),
			secondaryCta = buildCta(secondaryClientAction)
		}
	end, {
		userId,
		v6,
		primaryClientAction,
		secondaryClientAction,
		onClientActionSuccess,
		v5
	})
end

return useRowCtaFromClientActions
