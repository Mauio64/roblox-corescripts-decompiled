local module = require("@luauforge/deferred/gQn")
local module2 = require("@luauforge/deferred/gQo")

local button = module2.Button
local view = module2.View
local text = module2.Text
local buttonVariant = module2.Enums.ButtonVariant
local buttonSize = module2.Enums.ButtonSize
local fillBehavior = module2.Enums.FillBehavior
local iconName = module2.Enums.IconName

local module3 = require("@luauforge/deferred/gQr")
local authButtonClick = module3.Events.authButtonClick
local eventStreamConstants = module3.EventStreamConstants

local useDispatch = require("@luauforge/deferred/gQv").Hooks.RoactRodux.useDispatch

local module4 = require("@luauforge/deferred/gQw")
local fFlagLuaAppPlatformRestrictionsVpcUseUfo = require("@luauforge/deferred/gQt").FFlagLuaAppPlatformRestrictionsVpcUseUfo

local function VpcContinueButton(props)
	local v5 = useDispatch()
	local networking = props.networking
	local localUserId = props.localUserId
	local refreshUserAccess = props.refreshUserAccess
	local state, setState = module.useState(false)
	local state2, setState2

	if fFlagLuaAppPlatformRestrictionsVpcUseUfo then
		state2, setState2 = module.useState("Idle")
	else
		setState2 = nil
		state2 = nil
	end

	local function refreshAccess()
		if refreshUserAccess ~= nil then
			v5(refreshUserAccess(networking)):catch(function()
				setState(false)
			end)
		end
	end

	local function onUfoComplete(p2)
		if p2.reason == "Error" then
			setState2("Failed")
			return
		end

		if p2.reason ~= "Completed" or p2.outcome == "Cancel" then
			return
		end

		if p2.outcome == "Success" then
			setState(true)
			return
		end

		setState2("Refreshing")
		local function recheckPendingRequest()
			local v6 = tonumber(localUserId)

			if v6 == nil or v6 <= 0 then
				setState2("Idle")
			else
				module4(networking, v6):andThen(function(p3)
					if p3 then
						setState(true)
					end

					setState2("Idle")
				end)
			end
		end

		if refreshUserAccess == nil then
			recheckPendingRequest()
		else
			v5(refreshUserAccess(networking)):andThen(recheckPendingRequest, recheckPendingRequest)
		end
	end

	local function onContinue()
		authButtonClick(
			eventStreamConstants.Context.PlatformRestrictedPage,
			eventStreamConstants.Button.Continue
		)

		if state or fFlagLuaAppPlatformRestrictionsVpcUseUfo and state2 == "Refreshing" then
			return
		end

		if fFlagLuaAppPlatformRestrictionsVpcUseUfo then
			setState2("Idle")
		end

		local function fn(p2, items)
			if p2 == "Granted" then
				setState(true)

				if refreshUserAccess ~= nil then
					v5(refreshUserAccess(networking)):catch(function()
						setState(false)
					end)
				end
			else
				local v6 = false

				if typeof(items) == "table" then
					for k, item in items do
						if item == "Success" then
							v6 = true
							break
						end
					end
				end

				if v6 or p2 == "Pending" then
					setState(true)
				end
			end
		end

		props.openVpcWizard(fn, if fFlagLuaAppPlatformRestrictionsVpcUseUfo then onUfoComplete else nil)
	end

	module.useEffect(function()
		local v6 = tonumber(localUserId)

		if v6 == nil or v6 <= 0 then
			return
		end

		local v7 = false
		module4(networking, v6):andThen(function(p2)
			if not v7 and p2 then
				setState(true)
			end
		end)
		return function()
			v7 = true
		end
	end, { localUserId, networking })

	local createElement = module.createElement
	local v8 = if state then props.pendingText else props.text
	local v9 = if state then buttonVariant.Standard else buttonVariant.Emphasis
	local v7 = {
		text = v8,
		variant = v9,
		size = buttonSize.Large,
		fillBehavior = fillBehavior.Fill,
		width = UDim.new(1, 0),
		isDisabled = state or fFlagLuaAppPlatformRestrictionsVpcUseUfo and state2 == "Refreshing",
		isLoading = 0,
		icon = 0,
		onActivated = 0,
		testId = "platform-locked-continue-button",
		LayoutOrder = 0
	}
	local v10 = if fFlagLuaAppPlatformRestrictionsVpcUseUfo then state2 == "Refreshing" else false
	v7.isLoading = v10
	local v11 = if state then iconName.Clock else nil
	v7.icon = v11
	v7.onActivated = onContinue

	v7.LayoutOrder = fFlagLuaAppPlatformRestrictionsVpcUseUfo and 1 or props.LayoutOrder
	local element = createElement(button, v7)

	if not fFlagLuaAppPlatformRestrictionsVpcUseUfo then
		return element
	end

	local v12 = state2 == "Failed" and (not state and props.errorText ~= nil)
	local createElement2 = module.createElement
	local v14 = {
		tag = "col gap-small size-full-0 auto-y",
		LayoutOrder = props.LayoutOrder
	}

	local v16 = if v12 then module.createElement(text, {
		tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-center content-alert",
		Text = props.errorText,
		LayoutOrder = 2,
		testId = "platform-locked-continue-error"
	}) else nil
	return createElement2(view, v14, { Button = element, Error = v16 })
end

return VpcContinueButton
