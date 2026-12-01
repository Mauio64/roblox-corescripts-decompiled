local module = require("@luauforge/deferred/esG")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceSideSheet/Foundation")
local useLocalization = require("@luauforge/deferred/etm").Hooks.useLocalization

local module3 = require("@luauforge/deferred/fiK")
local module4 = require("@luauforge/deferred/fjg")
local module5 = require("@luauforge/deferred/esN")

local module6 = require("@luauforge/deferred/fjh")
local module7 = require("@luauforge/deferred/etn")

local view = Foundation.View
local text = Foundation.Text
local button = Foundation.Button
local textInput = Foundation.TextInput

local buttonVariant = Foundation.Enums.ButtonVariant
local inputSize = Foundation.Enums.InputSize

local function VerifyEmailPage(props)
	local v7 = if module7 and props.isCollegeCopy == true then module5.AddCollegeHeading else module5.AddSchoolHeading
	local v8 = if module7 and props.isCollegeCopy == true then module5.VerifyEmailHeadingCollege else module5.VerifyEmailHeading
	local v6 = {
		headerTitle = v7,
		heading = v8,
		body = module5.VerifyEmailBody,
		unidaysTerms = 0,
		continueAction = 0,
		termsOfService = 0,
		privacyPolicy = 0,
		emailPlaceholder = 0,
		noSchoolEmailAction = 0
	}
	local v9 = if module7 and props.isCollegeCopy == true then module5.VerifyEmailUnidaysTermsCollege else module5.VerifyEmailUnidaysTerms
	v6.unidaysTerms = v9

	v6.continueAction = module5.ActionContinue
	v6.termsOfService = module5.VerifyEmailUnidaysTermsOfService
	v6.privacyPolicy = module5.VerifyEmailUnidaysPrivacyPolicy
	v6.emailPlaceholder = module5.VerifyEmailPlaceholder

	local v10 = if module6 then module5.VerifyEmailNoSchoolEmailAction else nil
	v6.noSchoolEmailAction = v10
	local v11 = useLocalization(v6)

	local v12 = props.email:match("%S") ~= nil
	local createElement = module.createElement
	local v14 = {
		title = v11.headerTitle,
		onBack = props.onBack,
		testId = "schools-verify-email-page"
	}

	local v15 = {
		HeadingBody = module.createElement(
			view,
			{ LayoutOrder = 1, tag = "col align-x-left size-full-0 auto-y" },
			{
				Heading = module.createElement(text, {
					LayoutOrder = 1,
					Text = v11.heading,
					tag = "size-full-0 auto-y padding-bottom-xsmall text-heading-medium text-wrap text-align-x-left content-default"
				}),
				Body = module.createElement(text, {
					LayoutOrder = 2,
					Text = v11.body,
					tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default"
				})
			}
		),
		Wrapper = 0
	}

	local createElement2 = module.createElement

	local v18 = {
		EmailInput = module.createElement(textInput, {
			LayoutOrder = 1,
			label = "",
			text = props.email,
			placeholder = v11.emailPlaceholder,
			width = UDim.new(1, 0),
			size = inputSize.Medium,
			hasError = props.errorMessage ~= nil,
			hint = props.errorMessage or props.suggestedEmailMessage,
			hasClearButton = true,
			onChanged = props.onEmailChanged,
			onReturnPressed = props.onContinue
		}),
		UnidaysTerms = module.createElement(text, {
			LayoutOrder = 2,
			Text = v11.unidaysTerms,
			tag = "size-full-0 auto-y text-caption-medium text-wrap text-align-x-left content-muted"
		}),
		Continue = module.createElement(button, {
			LayoutOrder = 3,
			text = v11.continueAction,
			size = inputSize.Medium,
			variant = buttonVariant.Emphasis,
			width = UDim.new(1, 0),
			isLoading = props.isSubmitting,
			isDisabled = props.isSubmitting or not v12,
			onActivated = props.onContinue
		}),
		Links = module.createElement(
			view,
			{
				LayoutOrder = 4,
				tag = "row wrap align-x-center gap-xlarge size-full-0 auto-y"
			},
			{
				TermsOfService = module.createElement(text, {
					LayoutOrder = 1,
					Text = `<u>{v11.termsOfService}</u>`,
					RichText = true,
					onActivated = props.onTermsOfService,
					tag = "auto-xy text-body-small content-emphasis"
				}),
				PrivacyPolicy = module.createElement(text, {
					LayoutOrder = 2,
					Text = `<u>{v11.privacyPolicy}</u>`,
					RichText = true,
					onActivated = props.onPrivacyPolicy,
					tag = "auto-xy text-body-small content-emphasis"
				})
			}
		),
		NoSchoolEmail = 0,
		SchoolInterestSheet = 0
	}

	local v19 = if module6 and props.onNoSchoolEmail then module.createElement(
		view,
		{ LayoutOrder = 5, tag = "row align-x-center size-full-0 auto-y" },
		{
			Action = module.createElement(text, {
				Text = v11.noSchoolEmailAction,
				onActivated = props.onNoSchoolEmail,
				testId = "schools-verify-email-no-school-email",
				tag = "auto-xy text-title-medium content-emphasis"
			})
		}
	) else nil
	v18.NoSchoolEmail = v19

	local v20 = if module6 then props.schoolInterestSheet else nil
	v18.SchoolInterestSheet = v20
	v15.Wrapper = createElement2(view, {
		LayoutOrder = 2,
		tag = "col gap-large size-full-0 auto-y"
	}, v18)
	local element = createElement(module3, v14, v15)

	local createElement3 = module.createElement
	local fragment = module.Fragment

	local v23 = if props.showSchoolUnavailableDialog and props.onDismissSchoolUnavailable then module.createElement(module4, {
		onDismiss = props.onDismissSchoolUnavailable
	}) else nil
	return createElement3(fragment, nil, {
		Page = element,
		SchoolUnavailableDialog = v23
	})
end

return VerifyEmailPage
