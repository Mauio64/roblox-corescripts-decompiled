local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local module = require("@luauforge/deferred/gWz")
local getFStringBlackbirdUrl = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFStringBlackbirdUrl
local module2 = require("@luauforge/deferred/gWA")

local module3 = require("@luauforge/bundled/fOB")

local getSubscriptionPurchaseCloseCallback = require("@luauforge/bundled/fWC").Utils.getSubscriptionPurchaseCloseCallback

local function BlackbirdPageWrapper(props)
	local v5 = React.useMemo(getSubscriptionPurchaseCloseCallback, {})

	local v6 = module3.fromString(getFStringBlackbirdUrl())()

	if module2 then
		v6 ..= (string.find(v6, "?", 1, true) and "&" or "?") .. "plusDays=true"
	end

	return React.createElement(module, {
		isVisible = props.isVisible,
		DisplayOrder = props.DisplayOrder,
		url = v6,
		titleKey = "CommonUI.Features.Label.X",
		transitionAnimation = props.transitionAnimation,
		onClose = v5
	})
end

return BlackbirdPageWrapper
