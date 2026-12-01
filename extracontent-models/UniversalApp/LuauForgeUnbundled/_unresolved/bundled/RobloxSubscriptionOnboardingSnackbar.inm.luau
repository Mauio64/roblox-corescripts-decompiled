local module = require("@luauforge/bundled/inn")
local module2 = require("@luauforge/bundled/inl")
local module3 = require("@luauforge/bundled/ino")

local module4 = require("@luauforge/bundled/inp")

local useOverlay = module.Hooks.useOverlay
local useTokens = module.Hooks.useTokens

local v5 = { title = "Feature.RobloxSubscription.Label.TTSnackbar" }

local function RobloxSubscriptionOnboardingSnackbar()
	local v6 = useOverlay()
	local v7 = useTokens()
	local title = module4(v5).title

	if v6 and title ~= v5.title and title ~= "" then
		return module3.createPortal(module2.createElement(module.Snackbar_DEPRECATED, {
			AnchorPoint = Vector2.new(0.5, 1),
			Position = UDim2.new(0.5, 0, 1, -v7.Padding.XLarge),
			icon = module.Enums.IconName.RobloxPlus,
			testId = "roblox-subscription-onboarding-snackbar",
			title = title
		}), v6)
	end

	return nil
end

return RobloxSubscriptionOnboardingSnackbar
