local UserList = script:FindFirstAncestor("UserList")
local parent = UserList.Parent

local React = require(parent.React)
require(UserList.Common.Types)
local Constants = require(UserList.Common.Constants)
local ClientCtaRegistry = require(UserList.Cta.ClientCtaRegistry)
local useFriendingHandlers = require(UserList.Hooks.useFriendingHandlers)

local function fn() end

local function useRowCtaFromClientActions(data)
	local v = useFriendingHandlers({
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

	local v2 = state[userId]
	local primaryClientAction = data.primaryClientAction
	local secondaryClientAction = data.secondaryClientAction
	local onClientActionSuccess = data.onClientActionSuccess

	return React.useMemo(function()
		local function setInFlightAction(p: string, p2) -- 2 equivalent calls inferred from this helper
			setState(function(p3)
				local clone = table.clone(p3)
				clone[p] = p2
				return clone
			end)
		end

		local function runAction(p)
			local handlerKey = ClientCtaRegistry[p].handlerKey
			local v3

			if handlerKey then
				v3 = v[handlerKey]
			end

			if ref.current[userId] or not v3 then
				return
			end

			local v4 = userId
			ref.current[v4] = true
			setInFlightAction(v4, p) -- inferred equivalent call
			v3(v4, function()
				if onClientActionSuccess then
					onClientActionSuccess(p)
				end
			end):finally(function()
				ref.current[v4] = nil

				if ref2.current then
					setInFlightAction(v4) -- inferred equivalent call
				end
			end)
		end

		local function buildCta(p)
			local v3

			if p then
				v3 = ClientCtaRegistry[p]
			end

			if p == nil or v3 == nil then
				return nil
			end

			local v4

			if v2 == nil then
				v4 = false
			else
				v4 = v2 ~= p
			end

			local v5 = {
				type = v3.buttonType,
				icon = v3.icon,
				onActivated = 0,
				isDisabled = 0,
				isLoading = 0,
				minWidth = 0,
				maxWidth = 0
			}
			local onActivated

			if v3.isDisabled then
				onActivated = fn
			else
				onActivated = function()
					runAction(p)
				end
			end

			v5.onActivated = onActivated

			v5.isDisabled = (v3.isDisabled or v4) and true or nil
			v5.isLoading = v2 == p or nil
			v5.minWidth = Constants.DEFAULT_PRIMARY_CTA_MIN_WIDTH
			v5.maxWidth = Constants.DEFAULT_PRIMARY_CTA_MAX_WIDTH
			return v5
		end

		return {
			primaryCta = buildCta(primaryClientAction),
			secondaryCta = buildCta(secondaryClientAction)
		}
	end, { userId, v2, primaryClientAction, secondaryClientAction, onClientActionSuccess, v })
end

return useRowCtaFromClientActions
