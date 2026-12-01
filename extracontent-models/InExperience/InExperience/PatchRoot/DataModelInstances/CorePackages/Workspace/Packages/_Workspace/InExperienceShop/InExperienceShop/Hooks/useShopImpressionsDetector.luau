local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local parent = InExperienceShop.Parent

local React = require(parent.React)
local AppCommonLib = require(parent.AppCommonLib)
local Signal = AppCommonLib.Signal

local function useShopImpressionsDetector(data)
	local requestImpressionsSignal = React.useMemo(function()
		return Signal.new()
	end, {})

	local ref = React.useRef(nil)

	React.useEffect(function()
		local externalScrollSignal = data.externalScrollSignal

		if externalScrollSignal == nil then
			return function() end
		end

		local connection = externalScrollSignal:connect(function()
			requestImpressionsSignal:fire()
		end)

		return function()
			connection:disconnect()
		end
	end, { data.externalScrollSignal, requestImpressionsSignal })

	local onLayoutChange = React.useCallback(function()
		requestImpressionsSignal:fire()
	end, { requestImpressionsSignal })

	local pageFilter = React.useCallback(function()
		return data.isPageActive
	end, { data.isPageActive })

	return {
		gridRef = ref,
		onLayoutChange = onLayoutChange,
		impressionsDetector = React.useMemo(function()
			local Analytics = require(InExperienceShop.Analytics)
			local shopTagBasedImpressionsDetector = Analytics.ShopTagBasedImpressionsDetector
			local inExperienceShopUnifiedImpressionsReporter = Analytics.InExperienceShopUnifiedImpressionsReporter

			return React.createElement(shopTagBasedImpressionsDetector, {
				parentRef = ref,
				pageFilter = pageFilter,
				requestImpressionsSignal = requestImpressionsSignal,
				extensions = { inExperienceShopUnifiedImpressionsReporter(data.pageType) }
			})
		end, { data.pageType, pageFilter, requestImpressionsSignal })
	}
end

return useShopImpressionsDetector
