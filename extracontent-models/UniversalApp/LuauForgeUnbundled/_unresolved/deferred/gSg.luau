local module = require("@luauforge/deferred/gSh")
local module2 = require("@luauforge/deferred/gQV")

local constants = require("@luauforge/deferred/gQL").Constants
local EVENT_TYPES = constants.EVENT_TYPES
local VERIFICATION_TYPES = constants.VERIFICATION_TYPES
local INTERVENTION_TYPES = constants.INTERVENTION_TYPES
local PUNISHMENT_TYPE_TO_INTERVENTION_MAP = constants.PUNISHMENT_TYPE_TO_INTERVENTION_MAP

require("@luauforge/deferred/gQN")

local module3 = require("@luauforge/deferred/gQQ")
local useState = module3.useState
local useMemo = module3.useMemo
local useCallback = module3.useCallback
local useDispatch = require("@luauforge/deferred/gRt").Hooks.RoactRodux.useDispatch
local useRoactService = require("@luauforge/deferred/gRr").useRoactService
local roactNetworking = require("@luauforge/deferred/gRq").RoactNetworking
local navigateDown = require("@luauforge/deferred/gRu").Thunks.NavigateDown
local navigateBack = require("@luauforge/deferred/gRu").Thunks.NavigateBack
local appPage = require("@luauforge/deferred/gRv").AppPage
local module4 = require("@luauforge/deferred/gSk")

local fFlagSignalsNavP3Dispatch = require("@luauforge/deferred/gRb").FFlagSignalsNavP3Dispatch
local fFlagLuaAppVpcUpsellNamespace = require("@luauforge/deferred/gRb").FFlagLuaAppVpcUpsellNamespace

local fStringLuaAppVpcAccountManagementAmpNameSpace = require("@luauforge/deferred/gRb").FStringLuaAppVpcAccountManagementAmpNameSpace
local module5 = require("@luauforge/deferred/gSl")

local navigationCommands = if fFlagSignalsNavP3Dispatch then require("@luauforge/deferred/gRx").NavigationCommands else nil

local module6 = require("@luauforge/deferred/gQR")
local button = module6.Button
local buttonVariant = module6.Enums.ButtonVariant
local inputSize = module6.Enums.InputSize

local urlBuilder = require("@luauforge/deferred/gRG").UrlBuilder

local useNotApprovedPageContext = require("@luauforge/deferred/gRh").useNotApprovedPageContext

local function ReactivationButton(props)
	local state, setState = useState(false)

	local v5 = useDispatch()
	local v6 = if module5 then module4.useVpcLauncher() else nil
	local v7 = useRoactService(roactNetworking)
	local translations = useNotApprovedPageContext().translations

	local canReactivate = props.canReactivate

	local moderationDetail = props.moderationDetail
	local verificationCategory = moderationDetail.verificationCategory
	local v8 = PUNISHMENT_TYPE_TO_INTERVENTION_MAP[moderationDetail.punishmentTypeDescription]

	local v9 = useCallback(function()
		setState(true)

		if props.sendPageEvent then
			props.sendPageEvent(EVENT_TYPES.EmailVerificationClicked)
		else
			module2({ eventType = EVENT_TYPES.EmailVerificationClicked })
		end

		local v10 = {
			name = appPage.EmailVerification,
			detail = urlBuilder.fromString("www:")()
		}

		if fFlagSignalsNavP3Dispatch then
			navigationCommands.down(navigationCommands.fromLegacyPage(v10))
		else
			v5(navigateDown(v10))
		end
	end, { v5 })

	local v10 = useCallback(function()
		setState(true)

		if props.sendPageEvent then
			props.sendPageEvent(EVENT_TYPES.ParentVerificationClicked)
		else
			module2({ eventType = EVENT_TYPES.ParentVerificationClicked })
		end

		if v6 then
			local function clearLoading()
				setState(false)
			end
			local v11 = { punishmentType = "Chargeback" }
			v6({
				request = { requestType = "LiftPunishment", requestDetails = v11 },
				legacy = {
					featureName = "CanRequestPunishmentLifting",
					recourseData = v11,
					entryPointEventCtx = "banScreenChargebackLiftPunishment",
					nameSpace = if fFlagLuaAppVpcUpsellNamespace then fStringLuaAppVpcAccountManagementAmpNameSpace else nil,
					completionCallback = clearLoading
				},
				surface = "banScreenChargebackLiftPunishment",
				onComplete = clearLoading
			})
		else
			local v11 = {
				name = appPage.AmpWizardContainer,
				extraProps = {
					featureName = "CanRequestPunishmentLifting",
					recourseData = { punishmentType = "Chargeback" },
					entryPointEventCtx = "banScreenChargebackLiftPunishment",
					nameSpace = if fFlagLuaAppVpcUpsellNamespace then fStringLuaAppVpcAccountManagementAmpNameSpace else nil,
					completionCallback = function(p2, p3)
						if fFlagSignalsNavP3Dispatch then
							navigationCommands.back()
						else
							v5(navigateBack())
						end

						setState(false)
					end
				}
			}

			if fFlagSignalsNavP3Dispatch then
				navigationCommands.down(navigationCommands.fromLegacyPage(v11))
			else
				v5(navigateDown(v11))
			end
		end
	end, { v5, moderationDetail, v8, props.LogoutThunk, v6 })

	local v11 = useCallback(function()
		setState(true)

		if props.sendPageEvent then
			props.sendPageEvent(EVENT_TYPES.ReactivateClicked)
		else
			module2({ eventType = EVENT_TYPES.ReactivateClicked })
		end

		v5(module(v7, moderationDetail.punishmentId)):andThen(function()
			setState(false)
		end)
	end, { v5, v7, moderationDetail.punishmentId })

	local v12 = useMemo(function()
		if verificationCategory == VERIFICATION_TYPES.Parent then
			return { label = translations.parentVerificationButton, action = v10 }
		end

		if verificationCategory == VERIFICATION_TYPES.Email then
			return { label = translations.emailVerificationButton, action = v9 }
		end

		if v8 == INTERVENTION_TYPES.Banned and not canReactivate then
			return {
				label = translations.continueButton,
				action = function() end
			}
		end

		return { label = translations.continueButton, action = v11 }
	end, {
		canReactivate,
		v10,
		v9,
		v11,
		moderationDetail.endDate,
		verificationCategory,
		v8
	})

	return module3.createElement(button, {
		text = v12.label,
		onActivated = v12.action,
		variant = buttonVariant.Emphasis,
		size = inputSize.Medium,
		width = UDim.new(1, 0),
		isLoading = state,
		isDisabled = not canReactivate or not props.isAgreed or state,
		LayoutOrder = props.layoutOrder,
		testId = "reactivation-button"
	})
end

return module3.memo(ReactivationButton)
