local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local parent = InterstitialAdPlayer.Parent

local Foundation = require(parent.Foundation)
local Localization = require(parent.Localization)
local React = require(parent.React)
local DefaultTwoStepReportFlow = require(parent.GenericAbuseReporting.DefaultTwoStepReportFlow)
local UIBlox = require(parent.UIBlox)

local Button = Foundation.Button
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local ColorMode = Foundation.Enums.ColorMode
local InputSize = Foundation.Enums.InputSize
local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
local useLocalization = Localization.Hooks.useLocalization

local FFlagLuaAppStudioPrerollAdSimulation = require(InterstitialAdPlayer.Flags.FFlagLuaAppStudioPrerollAdSimulation)

local reportCategories = {
	{
		localizationKey = "CoreScripts.Ads.Label.InappropriateAd",
		value = "ABUSE_CATEGORY_INAPPROPRIATE_AD"
	}
}

local function ReportAdDialog(props)
	local v = useLocalization({
		IllegalContent = "CoreScripts.Ads.Label.IllegalContentReportingLink"
	})
	local illegalContentReportingUrl = props.illegalContentReportingUrl
	local footerContent = React.useCallback(function()
		if illegalContentReportingUrl == nil then
			return nil
		end

		local illegalContentReportingUrl2 = illegalContentReportingUrl
		return React.createElement(View, {
			tag = "col size-full-0 auto-y margin-x-medium padding-top-medium"
		}, {
			IllegalContent = React.createElement(Button, {
				text = v.IllegalContent,
				variant = ButtonVariant.Link,
				size = InputSize.Small,
				onActivated = function()
					props.onOpenExternally(illegalContentReportingUrl2)
				end
			})
		})
	end, { v.IllegalContent, illegalContentReportingUrl, props.onOpenExternally })

	local createElement = React.createElement
	local v2 = {
		style = { themeName = ColorMode.Dark }
	}

	local createElement2 = React.createElement
	local v3 = {
		analyticsContext = "Ad",
		onCloseProps = { hasPreviousSteps = false, onAbandon = props.onClose },
		onSubmitProps = { hasNextSteps = false, onSubmit = props.reportAbuse },
		onComplete = props.onClose,
		onSubmitAnalytics = 0,
		reportCategories = 0,
		reportCategoryDefaultKey = 0,
		isReportCategoryReadonly = true,
		localizationKeys = 0,
		footerContent = 0
	}
	local onSubmitAnalytics

	if FFlagLuaAppStudioPrerollAdSimulation then
		onSubmitAnalytics = props.reportAnalytics
	end

	v3.onSubmitAnalytics = onSubmitAnalytics
	v3.reportCategories = reportCategories
	v3.reportCategoryDefaultKey = reportCategories[1].value

	v3.localizationKeys = {
		formTitle = "CoreScripts.Ads.Label.ReportAd",
		completeTitle = "Feature.ReportAbuse.Title.SelectInSceneThankYou",
		completeDescription = "Feature.ReportAbuse.Label.SelectInSceneComplete"
	}

	if not illegalContentReportingUrl then
		footerContent = nil
	end

	v3.footerContent = footerContent
	return createElement(AppStyleProvider, v2, {
		Flow = createElement2(DefaultTwoStepReportFlow, v3)
	})
end

return ReportAdDialog
