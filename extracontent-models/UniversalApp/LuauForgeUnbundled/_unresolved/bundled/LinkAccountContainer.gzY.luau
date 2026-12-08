local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")

local module = require("@luauforge/bundled/gzZ")
local module2 = require("@luauforge/bundled/gAa")
local module3 = require("@luauforge/bundled/gzX")
local module4 = require("@luauforge/bundled/gAb")
local module5 = require("@luauforge/bundled/gAc")
local module6 = require("@luauforge/bundled/gAd")
local module7 = require("@luauforge/bundled/gAe")
local module8 = require("@luauforge/bundled/gDI")
local module9 = require("@luauforge/bundled/gDJ")
local appPage = require("@luauforge/bundled/gDK").AppPage
local module10 = require("@luauforge/bundled/gDL")
local useRoactService = module10.useRoactService
local navigateDown = require("@luauforge/bundled/gDM").Thunks.NavigateDown
local fFlagSignalsNavP3Dispatch = require("@luauforge/bundled/gDN").FFlagSignalsNavP3Dispatch

local navigationCommands = if fFlagSignalsNavP3Dispatch then require("@luauforge/bundled/gDO").NavigationCommands else nil

local module11 = require("@luauforge/bundled/gzV")
local module12 = require("@luauforge/bundled/gDP")
local module13 = require("@luauforge/bundled/gDQ")
local module14 = require("@luauforge/bundled/gHK")

local useDispatch = module9.Hooks.RoactRodux.useDispatch
local twoStepVerificationActionType = module4.Types.TwoStepVerificationActionType

local function useOnScreenKeyboard()
	local state, setState = module.useState(false)
	local state2, setState2 = module.useState(0)
	module.useEffect(function()
		local onScreenKeyboardVisibleChangedConnection = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible"):Connect(function()
			setState(UserInputService.OnScreenKeyboardVisible)
			setState2(not UserInputService.OnScreenKeyboardVisible and 0 or UserInputService.OnScreenKeyboardSize.Y)
		end)
		return function()
			onScreenKeyboardVisibleChangedConnection:Disconnect()
		end
	end, {})
	return state, state2
end

local function LinkAccountContainer(props)
	local v5 = useRoactService(module8.RoactNetworking)
	local v6 = module.useContext(module6.LocalizationRoactContext)
	local v7 = useDispatch()
	local v8 = module10.useScreenSize()
	local v9, v10 = useOnScreenKeyboard()
	local ref = module.useRef(props.isPageFocused)
	ref.current = props.isPageFocused

	local v11 = module.useMemo(function()
		local v12 = assert(
			module3.createRequests(module4.Middleware.createChallengeNetwork(
				nil,
				module5.createRequestInternalNetwork()
			)).linkCandidate,
			"SSO account link requests need FFlagLuaAppSsoLinkCandidate"
		)

		local function navigateDown2(p2)
			if fFlagSignalsNavP3Dispatch then
				navigationCommands.down(navigationCommands.fromLegacyPage(p2))
			else
				v7(navigateDown(p2))
			end
		end

		local function openWebView(p2)
			local v13 = {
				name = appPage.GenericWebPage,
				detail = p2,
				extraProps = { title = "", transitionAnimation = "SlideInFromBottom" }
			}

			if fFlagSignalsNavP3Dispatch then
				navigationCommands.down(navigationCommands.fromLegacyPage(v13))
			else
				v7(navigateDown(v13))
			end
		end

		return {
			getLinkCandidate = v12.getLinkCandidate,
			confirmLinkCandidate = v12.confirmLinkCandidate,
			fetchAccountSummaries = function(p2)
				return module3.LinkCandidate.fetchAccountSummaries(p2, {
					getUserById = function(p3)
						return module2.Thunks.GetUserById(v5, p3)
					end
				})
			end,
			getPasskeyAssertion = function()
				return module2.Utils.getPasskeyAssertion({
					startAuthentication = module7.Thunks.StartPasskeyAuthentication(v5),
					deviceBoundOnly = false
				})
			end,
			renderTwoStepVerification = function(p2, p3, data)
				module4.Middleware.renderTwoStepVerification({
					challengeId = p2,
					userId = p3,
					actionType = twoStepVerificationActionType.Login,
					callbacks = {
						onVerified = function(p4)
							data.onVerified(p4)
						end,
						onAbandoned = data.onAbandoned,
						onInvalidated = data.onInvalidated
					}
				})
			end,
			openAccountRecovery = function(p2)
				local v13 = {
					name = appPage.AccountRecovery,
					extraProps = { identifier = p2, recoverPassword = true }
				}

				if fFlagSignalsNavP3Dispatch then
					navigationCommands.down(navigationCommands.fromLegacyPage(v13))
				else
					v7(navigateDown(v13))
				end
			end,
			openWebView = openWebView,
			openEmailCodeHelp = function()
				openWebView("https://en.help.roblox.com/hc/articles/11014749736980")
			end,
			subscribeToSystemBack = function(onShowLeaveConfirmation)
				local showLeaveConfirmationConnection = GuiService.ShowLeaveConfirmation:Connect(onShowLeaveConfirmation)
				return function()
					showLeaveConfirmationConnection:Disconnect()
				end
			end,
			isPageFocused = function()
				return ref.current()
			end,
			analytics = module11.new({
				provider = props.provider,
				entryContext = props.host.entryContext
			}),
			format = module12.fromLocalization(v6)
		}
	end, { v5, v6, v7, props.provider, props.host })

	local v12 = module14({
		linkCandidateTokenId = props.linkCandidateTokenId,
		provider = props.provider,
		host = props.host,
		dependencies = v11
	})

	return module.createElement(module13, {
		model = v12,
		screenSize = v8,
		isKeyboardShowing = v9,
		keyboardHeight = v10
	})
end

return LinkAccountContainer
