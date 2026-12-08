local GuiService = game:GetService("GuiService")
local IXPService = game:GetService("IXPService")
local UserInputService = game:GetService("UserInputService")

local appUserLayers = require("@luauforge/deferred/gQJ").AppUserLayers
local module = require("@luauforge/deferred/gQK")
local constants = require("@luauforge/deferred/gQL").Constants
local module2 = require("@luauforge/deferred/gQO")
local module3 = require("@luauforge/deferred/gQP")
local module4 = require("@luauforge/deferred/gSs")
local module5 = require("@luauforge/deferred/gSt")
local module6 = require("@luauforge/deferred/gSu")
local module7 = require("@luauforge/deferred/gRd")
local module8 = require("@luauforge/deferred/gSA")
local notApprovedPageProvider = require("@luauforge/deferred/gRh").NotApprovedPageProvider
local pageAnalyticsProvider = require("@luauforge/deferred/gQS").PageAnalyticsProvider
local module9 = require("@luauforge/deferred/gSB")
local pageNavigationProvider = require("@luauforge/deferred/gQW").PageNavigationProvider
local roactNetworking = require("@luauforge/deferred/gRq").RoactNetworking
local module10 = require("@luauforge/deferred/gQV")
local module11 = require("@luauforge/deferred/gSC")
local module12 = require("@luauforge/deferred/gSD")
require("@luauforge/deferred/gQN")

local module13 = require("@luauforge/deferred/gQQ")
local useEffect = module13.useEffect
local useState = module13.useState

local useAppPolicy = require("@luauforge/deferred/gSE").useAppPolicy
local useLocalization = require("@luauforge/deferred/gRC").Hooks.useLocalization
local useRoactService = require("@luauforge/deferred/gRr").useRoactService

local module14 = require("@luauforge/deferred/gRs")
local usePreferredInput = module14.usePreferredInput

local view = require("@luauforge/deferred/gQR").View

local module15 = require("@luauforge/deferred/gRb")
local fFlagKidsNotApprovedPageTreatment = module15.FFlagKidsNotApprovedPageTreatment
local fFlagNotApprovedPageIXPExposure = module15.FFlagNotApprovedPageIXPExposure
local module16 = require("@luauforge/deferred/gSF")
local module17 = require("@luauforge/deferred/gSG")

local EVENT_TYPES = constants.EVENT_TYPES
local TRANSLATION_KEYS = constants.TRANSLATION_KEYS

local function NotApprovedPageV2(props)
	local state, setState = useState(true)
	local state2, setState2 = useState(nil)
	local v5

	if fFlagKidsNotApprovedPageTreatment or module16 then
		v5 = useAppPolicy(function(p2)
			local getAccountType = p2.getAccountType

			if getAccountType then
				return (getAccountType())
			end

			return nil
		end)
	else
		v5 = nil
	end

	local v6 = fFlagKidsNotApprovedPageTreatment and v5 == "Kids"
	local y = UserInputService.StatusBarSize.Y
	local y2 = UserInputService.BottomBarSize.Y
	local v7 = GuiService:GetSafeZoneOffsets().bottom

	if y2 ~= 0 then
		v7 = y2
	end

	local moderationDetail = props.moderationDetail
	local interventionType = props.interventionType

	local v8 = useRoactService(roactNetworking)
	local v9 = usePreferredInput() == module14.Input.Directional

	useEffect(function()
		module4(v8):andThen(function(p2)
			if p2.responseBody then
				setState2(p2.responseBody)
			end
		end):catch(function(p2)
			setState2({ educational_pass_eligible = false })
		end):finally(function()
			setState(false)
		end)
	end, { v8 })

	if module17 then
		useEffect(function()
			module5(v8):catch(function() end)
		end, { v8 })
	end

	useEffect(function()
		local v10 = if module16 then v5 == "Kids" else fFlagNotApprovedPageIXPExposure

		if v10 and game:GetEngineFeature("EnableLogFlagLinkedUserLayerExposure") then
			IXPService:LogFlagLinkedUserLayerExposure(appUserLayers.NotApprovedPageUserIDLayer)
		end

		local v11 = {
			eventType = EVENT_TYPES.PageRendered,
			interventionId = moderationDetail.interventionId,
			verificationCategory = moderationDetail.verificationCategory,
			isReactivationEligible = tostring(module(
				interventionType,
				moderationDetail.endDate,
				moderationDetail.verificationCategory
			)),
			punishedUserId = moderationDetail.punishedUserId
		}

		if fFlagKidsNotApprovedPageTreatment then
			v11.isKidsTreatment = tostring(v6)
		end

		module10(v11)
	end, {
		interventionType,
		moderationDetail.endDate,
		moderationDetail.verificationCategory,
		moderationDetail.interventionId,
		moderationDetail.punishedUserId,
		v5,
		v6
	})
	local v10

	if v6 then
		v10 = module2.Dictionary.join(TRANSLATION_KEYS, module7.TRANSLATION_KEYS)
	else
		v10 = TRANSLATION_KEYS
	end

	module11(moderationDetail, v10)
	module12(moderationDetail, v10)
	local v11 = useLocalization(v10)

	local element = module13.createElement(module3, {
		moderationDetail = moderationDetail,
		LogoutThunk = props.LogoutThunk
	})

	if state then
		return module13.createElement(module8)
	end

	local createElement = module13.createElement

	local createElement2 = module13.createElement

	local createElement3 = module13.createElement

	local createElement4 = module13.createElement
	local v19 = {
		tag = "col align-x-center align-y-center size-full bg-surface-0",
		padding = { top = UDim.new(0, y), bottom = UDim.new(0, v7) }
	}

	local createElement5 = module13.createElement

	local v24 = if v9 then Vector2.new(800, 1000) else Vector2.new(600, 800)
	return createElement(
		notApprovedPageProvider,
		{
			translations = v11,
			moderationDetail = moderationDetail,
			commutationEligibility = state2,
			isKidsTreatment = v6
		},
		createElement2(
			pageNavigationProvider,
			{ moderationDetail = moderationDetail },
			createElement3(pageAnalyticsProvider, { isKidsTreatment = v6 }, createElement4(view, v19, {
				InnerContainer = createElement5(view, {
					tag = "col size-full stroke-standard stroke-default radius-large bg-surface-100",
					sizeConstraint = { MaxSize = v24 },
					LayoutOrder = 1
				}, {
					HeaderSection = module13.createElement(module6, {
						moderationDetail = moderationDetail,
						LogoutThunk = props.LogoutThunk,
						LayoutOrder = 1
					}),
					Content = module13.createElement(
						view,
						{ tag = "col grow size-full-0", LayoutOrder = 2 },
						module13.createElement(module9, {
							moderationDetail = moderationDetail,
							LogoutThunk = props.LogoutThunk,
							commutationEligibility = state2
						})
					),
					Footer = module13.createElement(
						view,
						{ tag = "col size-full-0 auto-y", LayoutOrder = 3 },
						{ FooterContent = element }
					)
				})
			}))
		)
	)
end

return module13.memo(NotApprovedPageV2)
