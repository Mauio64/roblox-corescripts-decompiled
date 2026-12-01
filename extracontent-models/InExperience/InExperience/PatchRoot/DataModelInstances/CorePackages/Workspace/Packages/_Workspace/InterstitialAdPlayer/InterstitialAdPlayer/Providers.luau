local LocalizationService = game:GetService("LocalizationService")

local parent = script:FindFirstAncestor("InterstitialAdPlayer").Parent

local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local InExperienceLocales = require(parent.InExperienceLocales)
local Localization = require(parent.Localization)
local React = require(parent.React)
local ReactFocusNavigation = require(parent.ReactFocusNavigation)

local function Providers(p)
	local localization = React.useState(function()
		return InExperienceLocales.Localization.new(LocalizationService.RobloxLocaleId)
	end)

	local v = React.useState(function()
		return ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
	end)

	React.useEffect(function()
		return function()
			v:teardown()
		end
	end, { v })

	return React.createElement(Localization.LocalizationProvider, { localization = localization }, {
		FocusNavigation = React.createElement(ReactFocusNavigation.FocusNavigationContext.Provider, {
			value = v
		}, {
			Surfaces = React.createElement(FocusNavigationUtils.FocusNavigableSurfaceRegistry.Provider, nil, p.children)
		})
	})
end

return Providers
