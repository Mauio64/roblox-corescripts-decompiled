local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local parent = ProgressLoading.Parent

local Localization = require(parent.Localization)
local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)

local LoadingScreenTelemetry = require(ProgressLoading.LoadingScreenTelemetry)
require(script.Parent.RatingBadgeView)
local getRatingBadgeContent = require(script.Parent.getRatingBadgeContent)
require(script.Parent.RatingDisplayTypes)

local useLocalization = Localization.Hooks.useLocalization

local function useRatingBadgeViewModel(p)
	local v = SignalsReact.useSignalState(p.getDisplayRating)
	local separator = useLocalization({ separator = "Feature.GameDetails.Label.FriendsSeparator" }).separator
	return {
		content = React.useMemo(function()
			return getRatingBadgeContent(v, separator)
		end, { v, separator }),
		onPresented = React.useCallback(function(p2)
			if p2 ~= "Success" then
				LoadingScreenTelemetry.countRatingBadgeIconNotLoaded(p2)
			end

			p.reportPresented()
		end, { p })
	}
end

return useRatingBadgeViewModel
