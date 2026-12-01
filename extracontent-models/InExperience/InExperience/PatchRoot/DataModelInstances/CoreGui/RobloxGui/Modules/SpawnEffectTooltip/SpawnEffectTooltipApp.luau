local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)

local Snackbar_DEPRECATED = Foundation.Snackbar_DEPRECATED
local View = Foundation.View
local IconName = Foundation.Enums.IconName

local defineFastInt = game:DefineFastInt("SpawnEffectTooltipDurationSeconds", 4)

local function SpawnEffectTooltipApp(p)
	local state, setState = React.useState(true)
	React.useEffect(function()
		local thread = task.delay(defineFastInt, function()
			setState(false)
			p.onDismissed()
		end)
		return function()
			task.cancel(thread)
		end
	end, { p.onDismissed })

	if state then
		return React.createElement(
			View,
			{
				tag = "col align-x-center anchor-bottom-center size-full-0 auto-y",
				Position = UDim2.fromScale(0.5, 0.9)
			},
			{
				SnackbarContent = React.createElement(Snackbar_DEPRECATED, {
					title = RobloxTranslator:FormatByKey("Feature.RobloxSubscription.Notification.SpawnEffectFTUX"),
					icon = IconName.RobloxPlus
				})
			}
		)
	end

	return nil
end

return SpawnEffectTooltipApp
