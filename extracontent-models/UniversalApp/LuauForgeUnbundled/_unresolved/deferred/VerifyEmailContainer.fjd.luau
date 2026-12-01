local linkingProtocol = require("@luauforge/deferred/fje").LinkingProtocol
local module = require("@luauforge/deferred/esG")
local useLocalization = require("@luauforge/deferred/etm").Hooks.useLocalization

local module2 = require("@luauforge/deferred/fjf")
local module3 = require("@luauforge/deferred/esN")
local module4 = require("@luauforge/deferred/etE")
local module5 = require("@luauforge/deferred/fil")
local module6 = require("@luauforge/deferred/fji")
local module7 = require("@luauforge/deferred/etf")
local module8 = require("@luauforge/deferred/fjk")
local useSchoolVerificationFlow = require("@luauforge/deferred/etJ").useSchoolVerificationFlow
require("@luauforge/deferred/esJ")
local module9 = require("@luauforge/deferred/esI")
local module10 = require("@luauforge/deferred/fiy")
local module11 = require("@luauforge/deferred/fis")
local module12 = require("@luauforge/deferred/etL")
local module13 = require("@luauforge/deferred/fjh")
local module14 = require("@luauforge/deferred/fjl")
local module15 = require("@luauforge/deferred/etn")

local v5 = if module13 then require("@luauforge/deferred/fjm") else nil

local eventNames = module5.EventNames
local verifyErrorKind = module9.VerifyErrorKind

local defineFastString = game:DefineFastString(
	"SchoolsUnidaysTermsOfServiceUrl",
	"https://www.myunidays.com/roblox-tos"
)

local defineFastString2 = game:DefineFastString(
	"SchoolsUnidaysPrivacyPolicyUrl",
	"https://www.myunidays.com/roblox-pp"
)

local function VerifyEmailContainer(p2)
	local navigation = p2.navigation
	local v6 = useSchoolVerificationFlow()

	local v7 = module5.useSchoolsAnalytics()
	local v8 = if module15 then module7() else nil

	module.useEffect(function(): nil
		if module12 or not module11 then
			return nil
		end

		v7(eventNames.VerifyEmailPageLoad)
		return nil
	end, { v7 })

	local v9 = useLocalization({
		errorInvalidEmail = module3.VerifyEmailErrorInvalidEmail,
		errorNotSchoolEmail = module3.VerifyEmailErrorUnidaysEmailNotFound,
		errorAlreadyLinked = module3.VerifyEmailErrorAlreadyLinked,
		errorGeneric = module3.SomethingWentWrong
	})

	local state, setState = module.useState("")
	local state2, setState2 = module.useState(false)
	local state3, setState3 = module.useState(function(): nil
		return nil
	end)

	local state4, setState4 = module.useState(function(): nil
		return nil
	end)

	local state5, setState5 = module.useState(false)

	local v13 = if state4 then {
		module3.VerifyEmailSuggestedEmail,
		email = state4
	} else {
		module3.VerifyEmailSuggestedEmail,
		email = ""
	}
	local v14 = useLocalization({ suggestedEmail = v13 })

	local v15 = module.useCallback(function(p3)
		setState(p3)
		setState3(nil)
		setState4(nil)
		v6.clearSuggestedEmail()
	end, { v6 })

	local v16 = module.useCallback(function()
		navigation.pop()
	end, { navigation })

	local v17 = module.useCallback(function(p3)
		local kind = if typeof(p3) == "table" then p3.kind else nil

		if kind == verifyErrorKind.NotSchoolEmail then
			return v9.errorNotSchoolEmail
		end

		if kind == verifyErrorKind.AlreadyLinked then
			return v9.errorAlreadyLinked
		end

		return v9.errorGeneric
	end, {
		v9.errorInvalidEmail,
		v9.errorAlreadyLinked,
		v9.errorGeneric,
		v9.errorNotSchoolEmail
	})

	local v18 = module.useCallback(function(list)
		if #list ~= 1 then
			navigation.navigate(module4.SchoolSelection)

			return
		end

		v6.setSelectedSchool(list[1])
		navigation.navigate(module4.GraduationYear)
	end, { v6, navigation })

	local v19 = module.useCallback(function()
		if state2 then
			return
		end

		if state4 then
			setState4(nil)
			v6.clearSuggestedEmail()
			v18(v6.getSchools())
		else
			if module12 then
				v6.beginSubmitAttempt()
			end

			local v20 = module6(state)

			if module11 then
				v7(eventNames.VerifyEmailContinueClick, { valid = v20 })
			end

			if not v20 then
				setState3(v9.errorInvalidEmail)
				return
			end

			setState3(nil)
			setState2(true)

			module8(state):andThen(function(p3)
				local schools = p3.schools
				local suggestedEmail = p3.suggestedEmail

				if not suggestedEmail or suggestedEmail == "" then
					suggestedEmail = nil
				end

				if module11 then
					v7(eventNames.VerifyEmailSubmitSuccess, {
						schoolMatchCount = #schools
					})
				end

				v6.setSubmitResult(state, schools, suggestedEmail)

				if not suggestedEmail then
					v18(schools)
					return
				end

				setState4(suggestedEmail)

				if module11 then
					local v21 = string.split(suggestedEmail, "@")[2]
					v7(eventNames.VerifyEmailSuggestedEmailShown, {
						suggestedDomain = v21
					})
				end
			end):catch(function(p3)
				local kind = if typeof(p3) == "table" then p3.kind else nil

				if module11 then
					v7(eventNames.VerifyEmailSubmitFailure, {
						errorKind = kind or verifyErrorKind.Unknown
					})
				end

				if kind ~= verifyErrorKind.SchoolNotAvailable then
					setState3(v17(p3))
					return
				end

				if module11 then
					v7(eventNames.VerifyEmailSchoolUnavailableImpression)
				end

				if setState5 then
					setState5(true)
				end
			end):finally(function()
				setState2(false)
			end)
		end
	end, {
		v6,
		navigation,
		state,
		state2,
		state4,
		v18,
		v9.errorInvalidEmail,
		v17,
		v7
	})

	local v20 = module.useCallback(function()
		if setState5 then
			setState5(false)
		end
	end, {})
	local state6, v21, v22

	if module13 then
		local setState6
		state6, setState6 = module.useState(false)
		local function fn()
			if module14 and module11 then
				v7(eventNames.VerifyEmailNoSchoolEmailClick)
			end

			setState6(true)
		end

		v21 = module.useCallback(fn, { if module14 then v7 else nil })
		v22 = module.useCallback(function()
			setState6(false)
		end, {})
	else
		state6 = false
	end

	local v23 = module.useCallback(function()
		linkingProtocol.default:openURL(defineFastString)
	end, {})

	local v24 = module.useCallback(function()
		linkingProtocol.default:openURL(defineFastString2)
	end, {})

	local suggestedEmail = if state4 then v14.suggestedEmail else nil

	local createElement = module.createElement
	local v26 = {
		email = state,
		onEmailChanged = v15,
		errorMessage = state3,
		suggestedEmailMessage = suggestedEmail,
		isSubmitting = state2,
		onContinue = v19,
		onBack = v16,
		onTermsOfService = v23,
		onPrivacyPolicy = v24,
		showSchoolUnavailableDialog = state5,
		onDismissSchoolUnavailable = v20,
		onNoSchoolEmail = nil,
		schoolInterestSheet = 0,
		isCollegeCopy = 0
	}

	if not module13 then
		v21 = nil
	end

	v26.onNoSchoolEmail = v21

	local v27 = if module13 then module.createElement(v5, {
		isOpen = state6,
		onClose = v22,
		entryPoint = module14 and "verifyEmail" or nil
	}) else nil
	v26.schoolInterestSheet = v27

	if not module15 then
		v8 = nil
	end

	v26.isCollegeCopy = v8
	local element = createElement(module2, v26)

	if module12 and module11 then
		return module.createElement(module.Fragment, nil, {
			PageLoad = module.createElement(module10, {
				eventName = eventNames.VerifyEmailPageLoad
			}),
			Page = element
		})
	end

	return element
end

return VerifyEmailContainer
