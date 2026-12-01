local parent = script:FindFirstAncestor("AuthSignup").Parent

local Roact = require(parent.Roact)
require(parent.React)

local Otter = require(parent.Otter)
local UIBlox = require(parent.UIBlox)
local Foundation = require(parent.Foundation)
local IconSize = Foundation.Enums.IconSize
local Loading = Foundation.Loading

local OpenTypeSupport = UIBlox.Utility.OpenTypeSupport
local withStyle = UIBlox.Style.withStyle
local Localization = require(parent.Localization)
local withLocalization = Localization.withLocalization

local AuthCommon = require(parent.AuthCommon)
local formatBoldRichText = AuthCommon.Utils.formatBoldRichText
local FitChildren = AuthCommon.Components.FitChildren
local FitTextLabel = AuthCommon.Components.FitTextLabel
local AuthStatefulRoundCornerBorder = AuthCommon.Components.AuthStatefulRoundCornerBorder
local PasswordBox = AuthCommon.Components.PasswordBox
local GenericTextBox = AuthCommon.Components.GenericTextBox
local IssueTracker = AuthCommon.Components.IssueTracker

local InputValidity = AuthCommon.Enums.InputValidity
local RegisterAuditContent = AuthCommon.Components.RegisterAuditContent

local TextInput = Foundation.TextInput
local InputLabel = Foundation.InputLabel

local extended = Roact.PureComponent:extend("CollapsingTextInputValidator")

local SharedFlags = require(parent.SharedFlags)
local GetFFlagLuaAppEnable10ftSignUpView = SharedFlags.GetFFlagLuaAppEnable10ftSignUpView
local GetFFlagEnableAuthStatefulTextInputUpdates = SharedFlags.GetFFlagEnableAuthStatefulTextInputUpdates
local FFlagSignUpTrackFailedRequest = SharedFlags.FFlagSignUpTrackFailedRequest
local GetFFlagLuaAppEnableOpenTypeSupport = SharedFlags.GetFFlagLuaAppEnableOpenTypeSupport
local GetFFlagLuaAppEnableOpenTypeSignUpPageFix = SharedFlags.GetFFlagLuaAppEnableOpenTypeSignUpPageFix
local engineFeature = game:GetEngineFeature("EnableAndroidPasswordSuggestion")
local GetFFlagEnableAuditForSinglePageSignUp = SharedFlags.GetFFlagEnableAuditForSinglePageSignUp
local GetFFlagAuthCollapsingValidatorFoundationInput = SharedFlags.GetFFlagAuthCollapsingValidatorFoundationInput
local FFlagAuthValidatorStyleOverrides = SharedFlags.FFlagAuthValidatorStyleOverrides
local FFlagAuthValidatorRebindTextBoxRef = SharedFlags.FFlagAuthValidatorRebindTextBoxRef

local function computeIsInErrorState(p, data)
	if FFlagSignUpTrackFailedRequest and p.hasFieldFailed then
		return true
	end

	if not p.prerequisiteMet then
		return data.textBoxFocused or data.interactionBegan and data.inputTextToValidate ~= ""
	end

	if data.inputTextToValidate == "" then
		return false
	end

	return data.isInputTextValid == InputValidity.Invalid and data.interactionBegan
end

extended.defaultProps = { prerequisiteMet = true, captureFocusOnTapStart = true }

function extended:init()
	local props = self.props
	self.state = {
		inputTextToValidate = "",
		validatedInputText = "",
		isInputTextValid = InputValidity.Unvalidated,
		interactionBegan = false,
		textBoxFocused = false,
		textBoxHover = false,
		issueSummaryHeight = 0,
		issueFullListHeight = 0
	}

	self.isMounted = false
	self.frameRef = Roact.createRef()

	if self:isUsingFoundationTextInput() then
		self.foundationTextBoxRef = Roact.createRef()
		self.foundationProxyText = props.prefilledText or ""
		self.foundationTextBoxProxy = nil
	end

	if FFlagAuthValidatorRebindTextBoxRef and self.foundationTextBoxRef == nil then
		self.foundationTextBoxRef = Roact.createRef()
	end

	function self.getFrameRef()
		return self.props.frameRef or self.frameRef
	end

	local binding, updateIssueSummaryTextTransparency = Roact.createBinding(1)
	self.issueSummaryTextTransparency = binding
	self.updateIssueSummaryTextTransparency = updateIssueSummaryTextTransparency
	local binding2, updateIssueFullListTextTransparency = Roact.createBinding(1)
	self.issueFullListTextTransparency = binding2
	self.updateIssueFullListTextTransparency = updateIssueFullListTextTransparency
	local binding3, updateIssueCheckmarkTransparency = Roact.createBinding(1)
	self.issueCheckmarkTransparency = binding3
	self.updateIssueCheckmarkTransparency = updateIssueCheckmarkTransparency
	local binding4, updateIssueTrackerHeight = Roact.createBinding(UDim2.new(1, 0, 0, 0))
	self.issueTrackerHeight = binding4
	self.updateIssueTrackerHeight = updateIssueTrackerHeight

	function self.getContentGap()
		local props2 = self.props

		if FFlagAuthValidatorStyleOverrides and props2.contentGapOverride then
			return props2.contentGapOverride
		end

		if GetFFlagLuaAppEnable10ftSignUpView() and props2.tokens then
			return props2.tokens.boxPadding
		end

		return 5
	end

	self.issueTrailingPadding = self.issueTrackerHeight:map(function(udim: UDim2)
		return UDim.new(0, -math.max(0, self.getContentGap() - udim.Y.Offset))
	end)

	self.springOptions = { frequency = 3 }

	function self.onSizeChange(p, p2)
		local absoluteSize = p2.AbsoluteSize

		if absoluteSize.X > 0 and absoluteSize.Y > 0 then
			spawn(function()
				if self.isMounted then
					self:setState({ [p] = absoluteSize.Y })
				end
			end)
		end
	end

	function self.onIssueSummarySizeChange(p)
		self.onSizeChange("issueSummaryHeight", p)
	end

	function self.onIssueFullListSizeChange(p)
		self.onSizeChange("issueFullListHeight", p)
	end

	function self.textInputChangedCallback(p)
		spawn(function()
			local props2 = self.props

			if self.isMounted then
				local text = p.Text
				local onInputTextChanged = props2.onInputTextChanged

				if onInputTextChanged then
					onInputTextChanged(text, InputValidity.Unvalidated)
				end

				self:setState({
					inputTextToValidate = text,
					isInputTextValid = InputValidity.Unvalidated,
					interactionBegan = true
				})
			end
		end)
	end

	function self.foundationTextInputChangedCallback(foundationProxyText)
		self.foundationProxyText = foundationProxyText
		self.textInputChangedCallback({ Text = foundationProxyText })
	end

	function self.bindFoundationTextBoxProxy()
		local textBoxRef = self.props.textBoxRef

		if textBoxRef == nil or self.foundationTextBoxProxy ~= nil then
			return
		end

		local v = {
			CaptureFocus = function()
				local current = self.foundationTextBoxRef.current

				if current and current.focus then
					current.focus()
				end
			end,
			ReleaseFocus = function()
				local current = self.foundationTextBoxRef.current

				if current and current.releaseFocus then
					current.releaseFocus()
				end
			end,
			IsFocused = function(): boolean
				local current = self.foundationTextBoxRef.current

				if current and current.getIsFocused then
					return current.getIsFocused() == true
				end

				return false
			end
		}

		self.foundationTextBoxProxy = v
		textBoxRef.current = v

		setmetatable(v, {
			__index = function(_, p)
				if p == "Text" then
					return self.foundationProxyText or ""
				end

				return nil
			end,
			__newindex = function(_, p, value)
				if p ~= "Text" then
					rawset(v, p, value)

					return
				end

				local foundationProxyText = typeof(value) ~= "string" and "" or value
				self.foundationProxyText = foundationProxyText
				self.foundationTextInputChangedCallback(foundationProxyText)
			end
		})
	end

	function self.onTextValidated(validatedInputText, isInputTextValid, p)
		spawn(function()
			local props2 = self.props

			if self.isMounted and self.state.inputTextToValidate == validatedInputText then
				local onInputTextValidated = props2.onInputTextValidated

				if onInputTextValidated then
					if FFlagSignUpTrackFailedRequest then
						onInputTextValidated(validatedInputText, isInputTextValid, p)
					else
						onInputTextValidated(validatedInputText, isInputTextValid)
					end
				end

				self:setState({
					validatedInputText = validatedInputText,
					isInputTextValid = isInputTextValid
				})
			end
		end)
	end

	function self.onTextInputBoxFocused()
		spawn(function()
			local props2 = self.props

			if self.isMounted then
				local frameRef = self.getFrameRef()

				if props2.textBoxFocusedCallback and frameRef.current then
					props2.textBoxFocusedCallback(frameRef.current.AbsolutePosition)
				end

				self:setState({ textBoxFocused = true })
			end
		end)
	end

	function self.onMouseEnter()
		if self.isMounted then
			self:setState({ textBoxHover = true })
		end
	end

	function self.onMouseLeave()
		if self.isMounted then
			self:setState({ textBoxHover = false })
		end
	end

	function self.onTextInputBoxFocusLost()
		spawn(function()
			local props2 = self.props

			if self.isMounted then
				if props2.textBoxFocusLostCallback then
					props2.textBoxFocusLostCallback()
				end

				self:setState({ textBoxFocused = false })
			end
		end)
	end

	function self.onPositionChanged()
		spawn(function()
			local props2 = self.props

			if self.isMounted and self.state.textBoxFocused then
				local frameRef = self.getFrameRef()

				if props2.focusedTextBoxPositionChangedCallback and frameRef.current then
					props2.focusedTextBoxPositionChangedCallback(frameRef.current.AbsolutePosition)
				end
			end
		end)
	end

	function self.isInErrorState()
		local props2 = self.props

		local state = self.state

		if FFlagSignUpTrackFailedRequest and props2.hasFieldFailed then
			return true
		end

		local v

		if props2.prerequisiteMet then
			if state.inputTextToValidate == "" then
				return false
			end

			if state.isInputTextValid == InputValidity.Invalid then
				return state.interactionBegan
			end

			return false
		end

		v = state.textBoxFocused

		if v then
			return v
		end

		v = state.interactionBegan

		if v then
			return state.inputTextToValidate ~= ""
		end

		return v
	end

	function self.textInputBoxWithBorder()
		return withStyle(function(p)
			local props2 = self.props
			local tokens = props2.tokens
			local font = p.Font.Body.Font
			local textSize = p.Font.BaseSize * p.Font.Body.RelativeSize

			if GetFFlagLuaAppEnable10ftSignUpView() and tokens then
				textSize = tokens.textBodySize
			end

			local color = p.Theme.TextDefault.Color
			local transparency = p.Theme.TextDefault.Transparency
			local color2 = p.Theme.BackgroundUIContrast.Color
			local transparency2 = p.Theme.BackgroundUIContrast.Transparency
			local color3 = p.Theme.TextDefault.Color

			local placeholderText = props2.placeholderText
			local textInputType = props2.textInputType
			local returnKeyType = props2.returnKeyType

			local prefilledText = props2.prefilledText or ""

			if
				textInputType == Enum.TextInputType.Password
				or engineFeature and textInputType == Enum.TextInputType.NewPassword
			then
				return Roact.createElement(PasswordBox, {
					Size = UDim2.new(1, 0, 1, 0),
					Color = color2,
					Transparency = transparency2,
					TextSize = textSize,
					TextColor = color,
					TextTransparency = transparency,
					TextXAlignment = Enum.TextXAlignment.Left,
					Text = "",
					PlaceholderText = placeholderText,
					PlaceholderColor3 = nil,
					PlaceholderColor = color3,
					ReturnKeyType = returnKeyType,
					ManualFocusRelease = false,
					CaptureFocusOnTapStart = props2.captureFocusOnTapStart,
					Disabled = props2.disabled,
					onChangeText = self.textInputChangedCallback,
					onFocused = self.onTextInputBoxFocused,
					onFocusLost = self.onTextInputBoxFocusLost,
					onMouseEnter = self.onMouseEnter,
					onMouseLeave = self.onMouseLeave,
					onReturnPressedFromOnScreenKeyboard = props2.onReturnPressedFromOnScreenKeyboard,
					IsKeyboardOverlayUsed = props2.IsKeyboardOverlayUsed,
					TextBoxRef = props2.textBoxRef,
					CentralOverlayBlocksInput = props2.centralOverlayBlocksInput,
					hidePassword = props2.hidePassword,
					onToggleCallback = props2.onToggleCallback,
					IsNewPassword = engineFeature and (textInputType == Enum.TextInputType.NewPassword or textInputType == Enum.TextInputType.NewPasswordShown)
				})
			end

			local createElement = Roact.createElement
			local v = {
				Size = UDim2.new(1, 0, 1, 0),
				Text = prefilledText,
				Font = font,
				TextSize = textSize,
				TextColor = color,
				TextTransparency = transparency,
				TextXAlignment = Enum.TextXAlignment.Left,
				ClearTextOnFocus = false,
				Color = color2,
				Transparency = transparency2,
				TextInputType = textInputType,
				openTypeFeatures = 0,
				ReturnKeyType = 0,
				PaddingX = 12,
				PaddingY = 7,
				PlaceholderText = 0,
				PlaceholderColor = 0,
				onChangeText = 0,
				onFocused = 0,
				onFocusLost = 0,
				onMouseEnter = 0,
				onMouseLeave = 0,
				onReturnPressedFromOnScreenKeyboard = 0,
				NextSelectionDown = 0,
				TextBoxRef = 0
			}
			local openTypeFeatures

			if GetFFlagLuaAppEnableOpenTypeSupport() and GetFFlagLuaAppEnableOpenTypeSignUpPageFix() then
				openTypeFeatures = OpenTypeSupport:getUserNameStylisticAlternative()
			end

			v.openTypeFeatures = openTypeFeatures

			v.ReturnKeyType = returnKeyType

			v.PlaceholderText = placeholderText
			v.PlaceholderColor = color3
			v.onChangeText = self.textInputChangedCallback
			v.onFocused = self.onTextInputBoxFocused
			v.onFocusLost = self.onTextInputBoxFocusLost
			v.onMouseEnter = self.onMouseEnter
			v.onMouseLeave = self.onMouseLeave
			v.onReturnPressedFromOnScreenKeyboard = props2.onReturnPressedFromOnScreenKeyboard
			v.NextSelectionDown = props2.NextSelectionDown
			v.TextBoxRef = props2.textBoxRef
			return createElement(GenericTextBox, v)
		end)
	end

	function self.textInputBoxFoundation()
		local props2 = self.props
		local foundationInputSize, foundationIconTrailing

		if FFlagAuthValidatorStyleOverrides then
			foundationInputSize = props2.foundationInputSize
			foundationIconTrailing = props2.foundationIconTrailing
		end

		return Roact.createElement(TextInput, {
			LayoutOrder = 1,
			width = UDim.new(1, 0),
			size = foundationInputSize,
			iconTrailing = foundationIconTrailing,
			label = "",
			text = self.foundationProxyText or "",
			placeholder = props2.placeholderText,
			textInputType = props2.textInputType,
			hasError = self.isInErrorState(),
			isDisabled = props2.disabled,
			onChanged = self.foundationTextInputChangedCallback,
			onFocusGained = self.onTextInputBoxFocused,
			onFocusLost = self.onTextInputBoxFocusLost,
			onReturnPressed = props2.onReturnPressedFromOnScreenKeyboard,
			textBoxRef = self.foundationTextBoxRef,
			inputRef = props2.foundationInputRef,
			NextSelectionDown = props2.NextSelectionDown
		})
	end
end

function extended:isUsingFoundationTextInput()
	local props = self.props

	if FFlagAuthValidatorStyleOverrides then
		return props.useFoundationTextInput
	end

	return props.useFoundationTextInput and GetFFlagAuthCollapsingValidatorFoundationInput()
end

function extended:didMount()
	local props = self.props
	self.isMounted = true

	if self:isUsingFoundationTextInput() then
		self.bindFoundationTextBoxProxy()
	end

	self.motor = Otter.createGroupMotor({
		issueSummaryTextTransparency = 1,
		issueFullListTextTransparency = 1,
		issueCheckmarkTransparency = 1,
		issueTrackerHeight = 0
	})

	self.motor:onStep(function(data)
		self.updateIssueSummaryTextTransparency(data.issueSummaryTextTransparency)
		self.updateIssueFullListTextTransparency(data.issueFullListTextTransparency)
		self.updateIssueCheckmarkTransparency(data.issueCheckmarkTransparency)
		self.updateIssueTrackerHeight(UDim2.new(1, 0, 0, data.issueTrackerHeight))
	end)

	self.motor:onComplete(function()
		local props2 = self.props

		if props2.onAnimationStateChangeCallback then
			props2.onAnimationStateChangeCallback(props2.textInputType, false)
		end
	end)

	self.motor:start()

	local prefilledText = props.prefilledText

	if prefilledText and prefilledText ~= "" then
		self:setState({
			inputTextToValidate = prefilledText,
			isInputTextValid = InputValidity.Unvalidated,
			interactionBegan = false
		})
	end
end

function extended:didUpdate(data, data2)
	local props = self.props

	if self:isUsingFoundationTextInput() and data.prefilledText ~= props.prefilledText then
		self.foundationTextInputChangedCallback(props.prefilledText or "")
	end

	if FFlagAuthValidatorRebindTextBoxRef and data.useFoundationTextInput ~= props.useFoundationTextInput then
		if self:isUsingFoundationTextInput() then
			self.bindFoundationTextBoxProxy()
		else
			self.foundationTextBoxProxy = nil
			self.foundationProxyText = nil
		end
	end

	local textBoxFocused = self.state.textBoxFocused
	local v = self.state.issueSummaryHeight
	local issueFullListHeight = self.state.issueFullListHeight
	local showDetailedError = props.showDetailedError

	local v2 = data2.validatedInputText ~= ""

	local v3 = not (textBoxFocused and props.prerequisiteMet)
	local v4 = self.state.validatedInputText ~= ""

	local state = self.state
	local v5

	if FFlagSignUpTrackFailedRequest and props.hasFieldFailed then
		v5 = true
	elseif props.prerequisiteMet then
		if state.inputTextToValidate == "" or state.isInputTextValid ~= InputValidity.Invalid then
			v5 = false
		else
			v5 = state.interactionBegan
		end
	else
		v5 = state.textBoxFocused or state.interactionBegan and state.inputTextToValidate ~= ""
	end

	local v6

	if FFlagSignUpTrackFailedRequest and data.hasFieldFailed then
		v6 = true
	elseif data.prerequisiteMet then
		if data2.inputTextToValidate == "" or data2.isInputTextValid ~= InputValidity.Invalid then
			v6 = false
		else
			v6 = data2.interactionBegan
		end
	else
		v6 = data2.textBoxFocused or data2.interactionBegan and data2.inputTextToValidate ~= ""
	end

	if showDetailedError and v5 then
		v4 = true
		v3 = false
	end

	local v7

	if textBoxFocused or showDetailedError and v5 then
		v7 = if props.prerequisiteMet then issueFullListHeight else v
	else
		v7 = not v5 and 0 or v
	end

	local flag

	if props.pillClicked then
		local resetPillClicked = props.resetPillClicked
		assert(resetPillClicked, "pillClicked requires resetPillClicked")
		resetPillClicked()
		v7 = 0
		v = 0
		flag = true
	else
		flag = false
	end

	if textBoxFocused == data2.textBoxFocused and v2 == v4 and not (showDetailedError and v5) and v5 == v6 then
		if v ~= data2.issueSummaryHeight or issueFullListHeight ~= data2.issueFullListHeight then
			if flag then
				self.motor:setGoal({
					issueTrackerHeight = Otter.spring(v7, self.springOptions)
				})
			else
				self.motor:setGoal({ issueTrackerHeight = Otter.instant(v7) })
			end

			if props.onAnimationStateChangeCallback then
				props.onAnimationStateChangeCallback(props.textInputType, true)
			end
		end
	else
		self.motor:setGoal({
			issueSummaryTextTransparency = Otter.spring(v3 and 0 or 1, self.springOptions),
			issueFullListTextTransparency = Otter.spring(v3 and 1 or 0, self.springOptions),
			issueCheckmarkTransparency = Otter.spring(v4 and 0 or 1, self.springOptions),
			issueTrackerHeight = Otter.spring(v7, self.springOptions)
		})

		if props.onAnimationStateChangeCallback then
			props.onAnimationStateChangeCallback(props.textInputType, true)
		end
	end
end

function extended:willUnmount()
	local props = self.props
	self.isMounted = false
	self.motor:destroy()

	if
		self.foundationTextBoxProxy ~= nil
		and props.textBoxRef ~= nil
		and props.textBoxRef.current == self.foundationTextBoxProxy
	then
		props.textBoxRef.current = nil
		self.foundationTextBoxProxy = nil
	end
end

function extended:render()
	local props = self.props
	local layoutOrder = props.layoutOrder
	local titleTextKey = props.titleTextKey
	local summaryErrorTextKey = props.summaryErrorTextKey
	local validator = props.validator
	local validatorAdditionalProps = props.validatorAdditionalProps
	local inputTextToValidate = self.state.inputTextToValidate
	local tokens = props.tokens

	local textToValidate = not props.prerequisiteMet and "" or inputTextToValidate

	local borderState = AuthStatefulRoundCornerBorder.BorderState.Default

	if self.isInErrorState() then
		borderState = AuthStatefulRoundCornerBorder.BorderState.Error
	elseif self.state.textBoxFocused then
		borderState = AuthStatefulRoundCornerBorder.BorderState.Focused
	elseif self.state.textBoxHover then
		borderState = AuthStatefulRoundCornerBorder.BorderState.Hover
	end

	local usingFoundationTextInput = self:isUsingFoundationTextInput()

	if FFlagAuthValidatorRebindTextBoxRef and usingFoundationTextInput and self.foundationProxyText == nil then
		self.foundationProxyText = self.state.inputTextToValidate
	end

	local paddingTopOverride, useTrailingPadding, colorContentOverride, useFoundationTitle, foundationTitleSize, foundationTitleIsRequired, flag

	if FFlagAuthValidatorStyleOverrides then
		paddingTopOverride = props.paddingTopOverride
		useTrailingPadding = props.useTrailingPadding
		colorContentOverride = props.colorContentOverride
		useFoundationTitle = props.useFoundationTitle
		foundationTitleSize = props.foundationTitleSize
		foundationTitleIsRequired = props.foundationTitleIsRequired
		flag = props.foundationTitleIsBold == true
	else
		paddingTopOverride = nil
		useTrailingPadding = nil
		useFoundationTitle = nil
		flag = nil
		foundationTitleIsRequired = nil
		foundationTitleSize = nil
		colorContentOverride = nil
	end

	return withStyle(function(p)
		local textSize = p.Font.BaseSize * p.Font.CaptionHeader.RelativeSize
		local contentGap = self.getContentGap()

		if GetFFlagLuaAppEnable10ftSignUpView() and tokens then
			textSize = tokens.textCaptionHeaderSize
		end

		return withLocalization({ titleText = titleTextKey, summaryErrorText = summaryErrorTextKey })(function(p2)
			local createElement = Roact.createElement
			local fitFrame = FitChildren.FitFrame
			local v = {
				LayoutOrder = layoutOrder,
				Size = UDim2.new(1, 0, 0, 0),
				fitAxis = FitChildren.FitAxis.Height,
				BackgroundTransparency = 1,
				[Roact.Ref] = self.getFrameRef(),
				[Roact.Change.AbsolutePosition] = self.onPositionChanged
			}
			local children = {
				UIListLayout = Roact.createElement("UIListLayout", {
					FillDirection = Enum.FillDirection.Vertical,
					SortOrder = Enum.SortOrder.LayoutOrder,
					Padding = UDim.new(0, contentGap)
				}),
				Padding = 0,
				Title = 0,
				TextInputBox = 0,
				RegisterTitleAuditContent = 0,
				AnimatedWrapper = 0
			}

			local createElement2 = Roact.createElement
			local v2 = {
				PaddingTop = UDim.new(0, not paddingTopOverride and 5 or paddingTopOverride),
				PaddingBottom = 0
			}
			local paddingBottom

			if useTrailingPadding then
				paddingBottom = self.issueTrailingPadding
			else
				paddingBottom = UDim.new(0, not props.paddingBottomOverride and 5 or props.paddingBottomOverride)
			end

			v2.PaddingBottom = paddingBottom
			children.Padding = createElement2("UIPadding", v2)
			local title

			if useFoundationTitle then
				local createElement3 = Roact.createElement
				local text

				if flag then
					text = formatBoldRichText(p2.titleText or "")
				else
					text = p2.titleText or ""
				end

				title = createElement3(InputLabel, {
					LayoutOrder = 0,
					Text = text,
					RichText = flag,
					isRequired = foundationTitleIsRequired,
					size = foundationTitleSize
				})
			else
				title = Roact.createElement(FitTextLabel, {
					LayoutOrder = 0,
					Size = UDim2.new(1, 0, 0, 0),
					fitAxis = FitChildren.FitAxis.Height,
					BackgroundTransparency = 1,
					Text = p2.titleText or "",
					TextWrapped = true,
					Font = p.Font.CaptionHeader.Font,
					TextSize = textSize,
					TextColor3 = p.Theme.TextEmphasis.Color,
					TextTransparency = p.Theme.TextEmphasis.Transparency,
					TextXAlignment = Enum.TextXAlignment.Left
				})
			end

			children.Title = title
			local textInputBox

			if usingFoundationTextInput then
				textInputBox = Roact.createElement(self.textInputBoxFoundation)
			else
				local createElement3 = Roact.createElement
				local v3 = {
					size = UDim2.new(
						1,
						0,
						0,
						not (GetFFlagLuaAppEnable10ftSignUpView() and tokens) and 36 or tokens.textboxHeight
					),
					layoutOrder = 1,
					borderState = borderState
				}

				local v4 = {
					textbox = Roact.createElement(self.textInputBoxWithBorder),
					loadingSpinner = 0
				}
				local loadingSpinner

				if props.shouldShowLoadingIcon then
					loadingSpinner = Roact.createElement(Loading, {
						size = IconSize.Small,
						Position = UDim2.new(1, -22, 0.5, 0),
						AnchorPoint = Vector2.new(0.5, 0.5)
					})
				end

				v4.loadingSpinner = loadingSpinner
				textInputBox = createElement3(AuthStatefulRoundCornerBorder, v3, v4)
			end

			children.TextInputBox = textInputBox
			local registerTitleAuditContent

			if
				GetFFlagEnableAuditForSinglePageSignUp()
				and props.enableAuditContentCapture
				and RegisterAuditContent
			then
				registerTitleAuditContent = Roact.createElement(RegisterAuditContent, {
					translationKey = titleTextKey,
					translatedSourceString = p2.titleText
				})
			end

			children.RegisterTitleAuditContent = registerTitleAuditContent

			local createElement3 = Roact.createElement
			local v3 = {
				LayoutOrder = 2,
				BackgroundTransparency = 1,
				ClipsDescendants = true,
				Size = self.issueTrackerHeight
			}

			local createElement4 = Roact.createElement
			local v4 = { PaddingRight = UDim.new(0, 12), PaddingLeft = 0 }
			local paddingLeft

			if GetFFlagEnableAuthStatefulTextInputUpdates() then
				paddingLeft = UDim.new(0, 0)
			else
				paddingLeft = UDim.new(0, 12)
			end

			v4.PaddingLeft = paddingLeft
			local children2 = {
				Padding = createElement4("UIPadding", v4),
				IssueSummaryWrapper = Roact.createElement(FitChildren.FitFrame, {
					LayoutOrder = 2,
					Size = UDim2.new(1, 0, 0, 0),
					fitAxis = FitChildren.FitAxis.Height,
					BackgroundTransparency = 1,
					[Roact.Change.AbsoluteSize] = self.onIssueSummarySizeChange
				}, {
					IssueSummaryText = self.isInErrorState() and Roact.createElement(FitTextLabel, {
						Size = UDim2.new(1, 0, 0, 0),
						fitAxis = FitChildren.FitAxis.Height,
						BackgroundTransparency = 1,
						Text = p2.summaryErrorText or "",
						TextWrapped = true,
						Font = p.Font.CaptionBody.Font,
						TextSize = p.Font.BaseSize * p.Font.CaptionBody.RelativeSize,
						TextColor3 = p.Theme.Alert.Color,
						TextTransparency = self.issueSummaryTextTransparency,
						TextXAlignment = Enum.TextXAlignment.Left
					})
				}),
				IssueTrackerWrapper = 0
			}

			local createElement5 = Roact.createElement
			local fitFrame2 = FitChildren.FitFrame
			local onIssueFullListSizeChangesByAbsoluteSize = {
				LayoutOrder = 2,
				Size = UDim2.new(1, 0, 0, 0),
				fitAxis = FitChildren.FitAxis.Height,
				BackgroundTransparency = 1,
				[Roact.Change.AbsoluteSize] = self.onIssueFullListSizeChange
			}

			local createElement6 = Roact.createElement
			local v5 = {
				validator = validator,
				validatorAdditionalProps = validatorAdditionalProps,
				textToValidate = textToValidate,
				onTextValidated = self.onTextValidated,
				contentTransparency = self.issueFullListTextTransparency,
				checkmarkTransparency = self.issueCheckmarkTransparency,
				updateIssueCondition = props.updateIssueCondition,
				debounceTime = 0,
				colorContentOverride = 0
			}
			local debounceTime

			if FFlagSignUpTrackFailedRequest then
				debounceTime = props.debounceTime
			end

			v5.debounceTime = debounceTime
			v5.colorContentOverride = colorContentOverride
			children2.IssueTrackerWrapper = createElement5(fitFrame2, onIssueFullListSizeChangesByAbsoluteSize, {
				IssueTracker = createElement6(IssueTracker, v5)
			})
			children.AnimatedWrapper = createElement3("Frame", v3, children2)
			return createElement(fitFrame, v, children)
		end)
	end)
end

return extended
