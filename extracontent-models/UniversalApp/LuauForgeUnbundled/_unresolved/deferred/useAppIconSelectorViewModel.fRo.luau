local CorePackages = game:GetService("CorePackages")
local HttpService = game:GetService("HttpService")

local React = require(CorePackages.Packages.React)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState
local module = require("@luauforge/bundled/fQR")

local module2 = require("@luauforge/bundled/fQd")
local module3 = require("@luauforge/bundled/fRp")
local module4 = require("@luauforge/bundled/fQf")

local v5 = if module4 then require("@luauforge/bundled/fQc") else nil

require("@luauforge/deferred/fRn")

local function openRobloxPlusUpsell()
	module.initiateRobloxSubscriptionPurchase(
		nil,
		nil,
		nil,
		module.SurfaceName.SettingsAppIconUpsell,
		module.SurfaceContext.InApp
	)
end

local function openRobloxPlusUpsellWithPurchaseFlowUuid(guid)
	module.initiateRobloxSubscriptionPurchase(
		nil,
		nil,
		nil,
		module.SurfaceName.SettingsAppIconUpsell,
		module.SurfaceContext.InApp,
		nil,
		{
			clientSessionId = {
				clientSessionIdType = module.PurchaseClientSessionIdType.PurchaseFlowUUID,
				clientSessionId = guid
			}
		}
	)
end

local function useAppIconSelectorViewModel(p2)
	local v6 = module3(false)
	local v7 = useSignalState(v6.getAppIcon)
	local v9 = useSignalState(module.RobloxSubscriptionSignals.get().getHasRobloxSubscription) == true

	local ref = React.useRef(nil)
	local ref2 = if module4 then React.useRef(nil) else nil
	React.useEffect(function()
		local current = ref.current

		if v9 and current ~= nil then
			ref.current = nil
			local v10 = v6.setAppIcon(current)

			if module4 and v10 then
				v5.reportAppIconChanged(v9, current, v5.AppIconChangeReason.PostPurchase, ref2.current)
			end
		end
	end, { v9, v6 })

	return {
		options = React.useMemo(function()
			local result = {}

			for k, v10 in module2.ORDERED do
				local v11 = module2.REQUIRES_PLUS[v10] == true
				result[k] = {
					key = v10,
					label = p2[v10] or v10,
					image = module2.PREVIEW_IMAGE[v10],
					previewColor = module2.PREVIEW_COLOR[v10],
					isSelected = v10 == v7,
					isLocked = not module2.canUseAppIcon(v10, v9),
					showPlusIcon = v11
				}
			end

			return result
		end, { p2, v7, v9 }),
		onSelect = React.useCallback(function(current)
			if current == v6.getAppIcon(false) then
				if module4 then
					ref.current = nil
				end
			elseif module2.canUseAppIcon(current, v9) then
				if module4 then
					ref.current = nil
					v5.reportAppIconSelected(v9, current, v5.AppIconSelectedAction.Apply)
				end

				local v10 = v6.setAppIcon(current)

				if module4 and v10 then
					v5.reportAppIconChanged(v9, current, v5.AppIconChangeReason.UserSelected)
				end
			else
				ref.current = current

				if not module4 then
					module.initiateRobloxSubscriptionPurchase(
						nil,
						nil,
						nil,
						module.SurfaceName.SettingsAppIconUpsell,
						module.SurfaceContext.InApp
					)

					return
				end

				local guid = HttpService:GenerateGUID(false)
				openRobloxPlusUpsellWithPurchaseFlowUuid(guid)
				ref2.current = guid
				v5.reportAppIconSelected(v9, current, v5.AppIconSelectedAction.Upsell, guid)
			end
		end, { v6, v9 })
	}
end

return useAppIconSelectorViewModel
