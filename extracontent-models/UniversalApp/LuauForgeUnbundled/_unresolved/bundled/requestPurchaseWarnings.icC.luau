local module = require("@luauforge/bundled/icD")
local accessResponseEnum = module.AmpEnums.AccessResponseEnum
local module2 = require("@luauforge/bundled/ibn")
require("@luauforge/bundled/ibZ")
local getSduiPageEntrySnackbarStore = require("@luauforge/bundled/ibt").getSduiPageEntrySnackbarStore

local module3 = require("@luauforge/bundled/ibE")
local module4 = require("@luauforge/bundled/ibL")

local module5 = require("@luauforge/bundled/icE")
local module6 = require("@luauforge/bundled/icF")
local module7 = require("@luauforge/bundled/icy")
local module8 = require("@luauforge/bundled/icG")
local module9 = require("@luauforge/bundled/icH")
require("@luauforge/bundled/icI")
local module10 = require("@luauforge/bundled/icJ")
local module11 = require("@luauforge/bundled/icY")
local module12 = require("@luauforge/bundled/icZ")
local module13 = require("@luauforge/bundled/ibY")

local set = {
	[module7.U13PaymentModal] = true,
	[module7.U13MonthlyThreshold1Modal] = true,
	[module7.U13MonthlyThreshold2Modal] = true,
	[module7.ParentalConsentWarningPaymentModal13To17] = true
}

local v5 = {
	[module7.PurchaseDisabledRequestPendingModal] = "PurchaseDisabledModalShownParentalConsent",
	[module7.PurchaseDisabledUpdateSettingsModal] = "PurchaseDisabledModalShownDisabledBySelf",
	[module7.PurchaseDisabledAskParentModal] = "PurchaseDisabledModalShownParentalConsent"
}

local function noop() end

local function showWarningSnackbar(p2, p3)
	getSduiPageEntrySnackbarStore().show(p2, {
		title = p3,
		icon = module2.Enums.IconName.TriangleExclamation
	})
end

local function showDialog(p2, p3)
	module13().set(module3.PageScopeFieldPurchaseDialog, p3)
end

local function runSteps(data, configKey, p2, p3, callback, callback2, p4)
	if not callback2() then
		return
	end

	local v6 = p2[p3]

	if v6 == nil then
		p4.markPurchaseStarted()
		callback()
	else
		local function runNextStep()
			runSteps(data, configKey, p2, p3 + 1, callback, callback2, p4)
		end

		local action = v6.action
		local localization = data.dependencies.localization
		local tracking = p4.tracking

		if action ~= module7.NoAction and action ~= module7.FirstTimePurchaseConsent then
			p4.markPurchaseStarted()
		end

		if action == module7.NoAction then
			runSteps(data, configKey, p2, p3 + 1, callback, callback2, p4)
		elseif action == module7.FirstTimePurchaseConsent then
			module4.trackCounter("FirstTimePurchaseConsentShown")
			module13().set(module3.PageScopeFieldPurchaseDialog, {
				kind = "consent",
				action = action,
				continuePurchase = runNextStep
			})
		elseif set[action] then
			module4.trackCounter("PurchaseWarningModalShown", { action = action })

			if tracking then
				tracking.onPurchaseWarningShown(action)
			end

			module13().set(module3.PageScopeFieldPurchaseDialog, {
				kind = "warning",
				action = action,
				continuePurchase = runNextStep
			})
			module4.trackCounter("StoppedPurchaseWarning", { action = "PurchaseFlow" })
		elseif v5[action] then
			module4.trackCounter(v6.purchaseDisabledCounterName or v5[action])

			if tracking then
				tracking.onPurchaseDisabledShown(action)
			end

			module13().set(module3.PageScopeFieldPurchaseDialog, {
				kind = "disabled",
				action = action,
				tracking = tracking
			})
			module4.trackCounter("IneligiblePurchase")
		elseif action == module7.RequireEmailVerification then
			if tracking then
				tracking.onPurchaseWarningShown(action)
			end

			module12(data.dependencies.dispatch)
			module4.trackCounter("StoppedPurchaseWarning", { action = action })
			module4.trackCounter("StoppedPurchaseWarning", { action = "PurchaseFlow" })
		elseif action == module7.EconomicRestriction and v6.economicRestrictionDetails then
			local economicRestrictionDetails = v6.economicRestrictionDetails

			if tracking then
				tracking.onEconomicRestrictionShown()
			end

			local v7 = module11(
				localization,
				economicRestrictionDetails.expirationTimeInMinutes,
				economicRestrictionDetails.failureReason
			)
			getSduiPageEntrySnackbarStore().show(configKey, {
				title = v7,
				icon = module2.Enums.IconName.TriangleExclamation
			})

			module4.trackCounter("EconomicRestrictionModalShown")
			module4.trackCounter("IneligiblePurchase")
		elseif action == module7.AccessManagementUpsell and v6.accessManagementUpsellDetails then
			local accessManagementUpsellDetails = v6.accessManagementUpsellDetails
			module4.trackCounter("AccessManagementUpsellModalShown")

			local fn = module5 and function(p5, p6)
				module4.trackCounter("AccessManagementUpsellResult", {
					result = tostring(p5 == accessResponseEnum.Granted)
				})
			end or noop

			data.dependencies.dispatch(module.OpenAmpWizardContainer(
				accessManagementUpsellDetails.ampFeatureName,
				fn,
				accessManagementUpsellDetails.ampRecourseData,
				module3.AmpEntryPointEventCtx,
				nil,
				accessManagementUpsellDetails.ampNamespace,
				nil,
				nil,
				nil,
				true
			))

			module4.trackCounter("IneligiblePurchase")
		else
			local v7 = action == module7.GeneralError

			if v7 then
				local generalErrorDetails = v6.generalErrorDetails

				if generalErrorDetails then
					module4.trackCounter("PurchaseEligibility", {
						failureReason = generalErrorDetails.failureReason
					})
				else
					module4.trackCounter("PurchaseEligibilityFailedToFetch")
				end
			end

			local formatted = localization:Format("Feature.Premium.Heading.GeneralError")
			getSduiPageEntrySnackbarStore().show(configKey, {
				title = formatted,
				icon = module2.Enums.IconName.TriangleExclamation
			})

			if v7 then
				module4.trackCounter("IneligiblePurchase")
			end
		end
	end
end

local function requestPurchaseWarnings(data, p2, p3, p4)
	local configKey = data.configKey or data.appPage
	local v6 = module8()

	if v6 == nil then
		return
	end

	local flag = false
	local v7 = {
		markPurchaseStarted = function()
			if flag then
				return
			end

			flag = true
			module4.trackCounter("StartPurchase", { isQuickPay = "false" })

			if p4 then
				p4.onPurchaseStarted()
			end
		end,
		tracking = p4
	}

	local v8 = module9()

	module10(p2, module6 and function(p5)
		if not p5 and v8() then
			v7.markPurchaseStarted()
		end
	end or nil):andThen(function(p5)
		v6()
		runSteps(data, configKey, p5, 1, p3, v8, v7)
	end, function()
		v6()

		if v8() then
			v7.markPurchaseStarted()
			module4.trackCounter("PurchaseEligibilityFailedToFetch")
			local formatted = data.dependencies.localization:Format("Feature.Premium.Heading.GeneralError")
			getSduiPageEntrySnackbarStore().show(configKey, {
				title = formatted,
				icon = module2.Enums.IconName.TriangleExclamation
			})

			module4.trackCounter("IneligiblePurchase")
		end
	end)
end

return requestPurchaseWarnings
