local parent = script.Parent.Parent
local dependencies = require(parent.dependencies)
local UserAgreementUtils = require(parent.UserAgreementUtils)
local roact = dependencies.Roact
local uiBlox = dependencies.UIBlox
local foundation = dependencies.Foundation
local checkbox = foundation.Checkbox
local text = foundation.Text
local icon = foundation.Icon
local enums = foundation.Enums
local normalizeFontFace = foundation.Utility.normalizeFontFace

local withLocalization = dependencies.Localization.withLocalization
local withStyle = uiBlox.Core.Style.withStyle

local t = dependencies.t
local fitFrame = dependencies.FitFrame
local UserAgreementsListItem = require(script.Parent.UserAgreementsListItem)
local fFlagEnableModularizedUserAgreementsList = dependencies.SharedFlags.FFlagEnableModularizedUserAgreementsList
local getFFlagVngTOSRevisedEnabled = dependencies.SharedFlags.GetFFlagVngTOSRevisedEnabled
local defineFastFlag = game:DefineFastFlag("AgreementItemsOrderFixEnabled", false)

local _ = { REQUIRED = "REQUIRED", OPTIONAL = "OPTIONAL" }

local extended = roact.PureComponent:extend("UserAgreementsList")

extended.validateProps = t.strictInterface({
	LayoutOrder = t.optional(t.integer),
	agreements = t.array(t.strictInterface({
		id = t.string,
		agreementType = t.string,
		clientType = t.string,
		displayUrl = t.string,
		regulationType = t.string,
		agreementBodyText = t.optional(t.string)
	})),
	checkBoxStates = t.optional(t.map(t.string, t.boolean)),
	setCheckBoxStates = t.optional(t.callback),
	separateRequiredOptional = t.optional(t.boolean),
	margin = t.optional(t.strictInterface({
		top = t.integer,
		right = t.integer,
		bottom = t.integer,
		left = t.integer
	})),
	verticalSpaceOffset = t.optional(t.integer),
	isAgreeAllChecked = t.optional(t.boolean),
	useScrollableFrame = t.optional(t.boolean),
	disableInnerScrolling = t.optional(t.boolean),
	useMutedCheckboxText = t.optional(t.boolean),
	useExternalLinkArrowForAgreementRows = t.optional(t.boolean),
	agreementTitleKeys = t.optional(t.map(t.string, t.string)),
	agreementTypeOrder = t.optional(t.map(t.string, t.integer)),
	listItemHeight = t.optional(t.integer),
	horizontalPadding = t.optional(t.integer),
	checkboxLabelGap = t.optional(t.integer),
	useLabelMediumSectionTitles = t.optional(t.boolean),
	useContrastUncheckedCheckbox = t.optional(t.boolean),
	useChevronArrow = t.optional(t.boolean),
	useBoldTitle = t.optional(t.boolean),
	requiredSectionEndRef = t.optional(t.union(t.table, t.callback))
})

extended.defaultProps = { margin = fitFrame.Rect.square(0) }

function shouldCreateRowsForAgreementType(p, p2): boolean
	local agreementType = p.agreementType
	local v = string.find(agreementType:lower(), "optional")

	if tostring(p2) == tostring("REQUIRED") and not v or tostring(p2) == tostring("OPTIONAL") and v then
		return true
	end

	return false
end

function updateTable(p, p2, p3)
	local clone = table.clone(p)
	clone[p2] = p3
	return clone
end

function sortAgreementsByType(list, p)
	local v = {}

	for i, item in ipairs(list) do
		v[item] = i
	end

	local clone = table.clone(list)
	table.sort(clone, function(a, b): boolean
		local v2 = p[a.agreementType] or 1e999
		local v3 = p[b.agreementType] or 1e999

		if v2 == v3 then
			return v[a] < v[b]
		end

		return v2 < v3
	end)

	return clone
end

local function createContrastStrokeCheckbox(props, p, fn)
	local color3 = props.Color.Stroke.Default.Color3
	local background = props.Color.ActionSubEmphasis.Background
	local createElement = roact.createElement
	local v = {}
	v.Size = UDim2.fromOffset(props.Size.Size_600, props.Size.Size_600)
	local backgroundColor

	if p then
		backgroundColor = background.Color3
	else
		backgroundColor = Color3.new(1, 1, 1)
	end

	v.BackgroundColor3 = backgroundColor
	v.BackgroundTransparency = not p and 1 or background.Transparency
	v.AutoButtonColor = false
	v.BorderSizePixel = 0
	v[roact.Event.Activated] = fn
	local v2 = {
		UICorner = roact.createElement("UICorner", {
			CornerRadius = UDim.new(0, props.Radius.Small)
		}),
		UIStroke = 0,
		Check = 0
	}

	local createElement2 = roact.createElement

	if p then
		color3 = background.Color3
	end

	v2.UIStroke = createElement2("UIStroke", {
		Color = color3,
		Transparency = not p and 0.6 or background.Transparency,
		Thickness = 1
	})
	local check

	if p then
		check = roact.createElement(icon, {
			name = enums.IconName.Check,
			size = enums.IconSize.Small,
			style = props.Color.ActionSubEmphasis.Foreground,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5)
		})
	end

	v2.Check = check
	return createElement("ImageButton", v, v2)
end

function extended:getListItemsWithCheckBoxes(_, count, p, p2, p3, callback)
	local agreements = {}

	if self.props.agreementTypeOrder then
		agreements = sortAgreementsByType(self.props.agreements, self.props.agreementTypeOrder)
	else
		for _, agreement in pairs(self.props.agreements) do
			table.insert(agreements, agreement)
		end
	end

	local horizontalPadding = self.props.horizontalPadding or p2.Size.Size_600
	local checkboxLabelGap = self.props.checkboxLabelGap or p2.Size.Size_400
	local listItemHeight = self.props.listItemHeight or 55
	local v = horizontalPadding + p2.Size.Size_600
	local v2 = not self.props.listItemHeight and 0 or -p2.Size.Size_600

	local v3 = {}
	local v4 = {}

	for _, v5 in ipairs(agreements) do
		local agreementType = v5.agreementType

		if UserAgreementUtils.CheckAgreementTypeExists(agreementType) then
			table.insert(v3, v5)
		else
			table.insert(v4, v5)
		end
	end

	local v5 = { true, false }
	local children = {}

	for i, list in ipairs({ v3, v4 }) do
		for _, item in ipairs(list) do
			local agreementTypeExists = v5[i]
			local isChecked = p3[item.id]

			if not shouldCreateRowsForAgreementType(item, p) then
				continue
			end

			count += 1

			local v6 = "Item." .. item.id
			local createElement = roact.createElement
			local v7 = {
				BackgroundTransparency = 1,
				AutomaticSize = Enum.AutomaticSize.Y,
				Size = UDim2.new(1, 0, 0, 0),
				LayoutOrder = count
			}

			local children2 = {
				Layout = roact.createElement("UIListLayout", {
					FillDirection = Enum.FillDirection.Horizontal,
					SortOrder = Enum.SortOrder.LayoutOrder
				}),
				CheckboxFrame = 0,
				AgreementRow = 0
			}

			local createElement2 = roact.createElement
			local v8 = { BackgroundTransparency = 1, Size = UDim2.new(0, v, 1, 0), LayoutOrder = 0 }

			local v9 = {
				Padding = roact.createElement("UIPadding", {
					PaddingLeft = UDim.new(0, horizontalPadding),
					PaddingTop = UDim.new(0, self.props.listItemHeight and 0 or p2.Size.Size_300)
				}),
				Layout = 0,
				Checkbox = 0
			}
			local layout

			if self.props.listItemHeight then
				layout = roact.createElement("UIListLayout", {
					VerticalAlignment = Enum.VerticalAlignment.Center
				})
			end

			v9.Layout = layout
			local checkbox2

			if self.props.useContrastUncheckedCheckbox then
				local v10 = item
				checkbox2 = createContrastStrokeCheckbox(p2, isChecked, function()
					local v11 = not isChecked

					callback(updateTable(p3, v10.id, v11), v10.id, v11)
				end)
			else
				local v10 = item
				checkbox2 = roact.createElement(checkbox, {
					Size = UDim2.new(1, 0, 1, 0),
					label = "",
					isChecked = isChecked,
					onActivated = function()
						local v11 = not isChecked

						callback(updateTable(p3, v10.id, v11), v10.id, v11)
					end
				})
			end

			v9.Checkbox = checkbox2
			children2.CheckboxFrame = createElement2("Frame", v8, v9)

			local createElement3 = roact.createElement
			local size

			if not getFFlagVngTOSRevisedEnabled() then
				size = UDim2.new(1, v2, 0, listItemHeight)
			end

			local minHeight

			if getFFlagVngTOSRevisedEnabled() then
				minHeight = listItemHeight
			end

			local widthOffset

			if getFFlagVngTOSRevisedEnabled() then
				widthOffset = v2
			end

			children2.AgreementRow = createElement3(UserAgreementsListItem, {
				LayoutOrder = count,
				Size = size,
				minHeight = minHeight,
				widthOffset = widthOffset,
				agreement = item,
				agreementTitleKey = self.props.agreementTitleKeys and self.props.agreementTitleKeys[item.agreementType],
				agreementTypeExists = agreementTypeExists,
				margin = fitFrame.Rect.quad(0, horizontalPadding, 0, checkboxLabelGap),
				hideLink = true,
				checkBoxPresent = true,
				useMutedText = self.props.useMutedCheckboxText,
				useExternalLinkArrow = self.props.useExternalLinkArrowForAgreementRows
			})
			children[v6] = createElement("Frame", v7, children2)
		end
	end

	return children
end

function getTableCount(items)
	local count = 0

	for _ in pairs(items) do
		count += 1
	end

	return count
end

function setLayoutOrder(items, value)
	assert(type(value) == "number", "Expected 'start' to be a number")
	local count = 0
	local result = {}

	for _, item in pairs(items) do
		for k in pairs(item.props) do
			if k ~= "LayoutOrder" then
				continue
			end

			count += 1
			item.props.LayoutOrder = value + count
			table.insert(result, item)
		end
	end

	return result
end

local function setLayoutOrderPreservingExistingOrder(items, p: number)
	local v = {}

	for _, item in pairs(items) do
		if item.props and item.props.LayoutOrder ~= nil then
			table.insert(v, item)
		end
	end

	table.sort(v, function(a, b): boolean
		return a.props.LayoutOrder < b.props.LayoutOrder
	end)

	for i, v2 in ipairs(v) do
		v2.props.LayoutOrder = p + i
	end

	return items
end

function extended:getListItems(_)
	local margin = self.props.margin
	local agreements = self.props.agreements

	local agreements2 = {}
	local agreements3 = {}

	for _, agreement in ipairs(agreements) do
		local agreementType = agreement.agreementType

		if UserAgreementUtils.CheckAgreementTypeExists(agreementType) then
			table.insert(agreements2, agreement)
		else
			table.insert(agreements3, agreement)
		end
	end

	local v = { true, false }
	local count = 0
	local children = {}

	for i, list in ipairs({ agreements2, agreements3 }) do
		for _, item in ipairs(list) do
			local agreementTypeExists = v[i]

			count += 1

			if defineFastFlag then
				local createElement = roact.createElement
				local size

				if not getFFlagVngTOSRevisedEnabled() then
					size = UDim2.new(1, 0, 0, 55)
				end

				local v2 = {
					LayoutOrder = count,
					Size = size,
					minHeight = getFFlagVngTOSRevisedEnabled() and 55 or nil,
					agreement = item,
					agreementTypeExists = agreementTypeExists,
					margin = fitFrame.Rect.quad(0, margin.right, 0, margin.left),
					useChevronArrow = self.props.useChevronArrow,
					useBoldTitle = self.props.useBoldTitle
				}
				table.insert(children, (createElement(UserAgreementsListItem, v2)))
			else
				local v2 = "Item." .. item.id
				local createElement = roact.createElement
				local size

				if not getFFlagVngTOSRevisedEnabled() then
					size = UDim2.new(1, 0, 0, 55)
				end

				children[v2] = createElement(UserAgreementsListItem, {
					LayoutOrder = count,
					Size = size,
					minHeight = getFFlagVngTOSRevisedEnabled() and 55 or nil,
					agreement = item,
					agreementTypeExists = agreementTypeExists,
					margin = fitFrame.Rect.quad(0, margin.right, 0, margin.left),
					useChevronArrow = self.props.useChevronArrow,
					useBoldTitle = self.props.useBoldTitle
				})
			end
		end
	end

	return children
end

function extended:checkBoxPropsExist(): boolean
	return self.props.checkBoxStates ~= nil
		and self.props.setCheckBoxStates ~= nil
		and self.props.isAgreeAllChecked ~= nil
end

function extended:shouldReturnScrollableFrame()
	local useScrollableFrame = self.props.useScrollableFrame or false
	return fFlagEnableModularizedUserAgreementsList and useScrollableFrame
end

function extended:render()
	return withStyle(function(p)
		local theme = p.Theme
		local layoutOrder = self.props.LayoutOrder
		local margin = self.props.margin
		local listItems = self:getListItems(theme)

		if not self:shouldReturnScrollableFrame() then
			return roact.createElement(fitFrame.FitFrameVertical, {
				LayoutOrder = layoutOrder,
				BackgroundTransparency = 1,
				width = UDim.new(1, 0),
				FillDirection = Enum.FillDirection.Vertical,
				HorizontalAlignment = Enum.HorizontalAlignment.Right,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				margin = fitFrame.Rect.quad(margin.top, 0, margin.bottom, 0)
			}, listItems)
		end

		local separateRequiredOptional = self.props.separateRequiredOptional or false
		local verticalSpaceOffset = self.props.verticalSpaceOffset or 0
		local tokens = p.Tokens

		local v = {}
		local v2

		if self:checkBoxPropsExist() then
			v2 = self:getListItemsWithCheckBoxes(
				theme,
				0,
				"REQUIRED",
				tokens,
				self.props.checkBoxStates,
				self.props.setCheckBoxStates
			)

			v = self:getListItemsWithCheckBoxes(
				theme,
				getTableCount(listItems),
				"OPTIONAL",
				tokens,
				self.props.checkBoxStates,
				self.props.setCheckBoxStates
			)
		else
			v2 = self:getListItems(theme)
		end

		local v3, v4

		if self.props.agreementTypeOrder then
			v3 = setLayoutOrderPreservingExistingOrder(v2, 1)
			v4 = setLayoutOrderPreservingExistingOrder(v, getTableCount(listItems) + 4)
		else
			v3 = setLayoutOrder(v2, 1)
			v4 = setLayoutOrder(v, getTableCount(listItems) + 4)
		end

		local disableInnerScrolling = self.props.disableInnerScrolling or false
		local v5 = disableInnerScrolling and "Frame" or "ScrollingFrame"
		local v6 = {
			LayoutOrder = layoutOrder,
			Size = 0,
			AutomaticSize = 0,
			BackgroundTransparency = 1,
			ScrollingEnabled = 0,
			BorderSizePixel = 0,
			CanvasSize = 0,
			ScrollingDirection = 0,
			ScrollBarThickness = 0
		}
		local size

		if disableInnerScrolling then
			size = UDim2.new(1, 0, 0, 0)
		else
			size = UDim2.new(1, 0, 1, -verticalSpaceOffset)
		end

		v6.Size = size
		local automaticSize

		if disableInnerScrolling then
			automaticSize = Enum.AutomaticSize.Y
		end

		v6.AutomaticSize = automaticSize

		v6.ScrollingEnabled = not disableInnerScrolling or nil
		local canvasSize

		if not disableInnerScrolling then
			canvasSize = UDim2.new(1, 0, 1, 0)
		end

		v6.CanvasSize = canvasSize
		local scrollingDirection

		if not disableInnerScrolling then
			scrollingDirection = Enum.ScrollingDirection.Y
		end

		v6.ScrollingDirection = scrollingDirection
		v6.ScrollBarThickness = not disableInnerScrolling and 2 or nil
		return withLocalization({
			required = "CommonUI.UserAgreements.Popup.Agreement.Required",
			optional = "CommonUI.UserAgreements.Popup.Agreement.Optional"
		})(function(p2)
			local createElement = roact.createElement
			local v7 = {
				UIListLayout = roact.createElement("UIListLayout", {
					SortOrder = Enum.SortOrder.LayoutOrder
				}),
				RequiredTitleText = 0,
				ItemsRequired = 0,
				RequiredSectionEnd = 0,
				OptionalTitleText = 0,
				OptionalItems = 0
			}

			local requiredTitleText = separateRequiredOptional

			if requiredTitleText then
				local createElement2 = roact.createElement
				local v8 = {
					LayoutOrder = 0,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					BackgroundTransparency = 1
				}

				local createElement3 = roact.createElement
				local v9 = {
					PaddingLeft = UDim.new(0, self.props.horizontalPadding or tokens.Size.Size_600),
					PaddingTop = UDim.new(0, disableInnerScrolling and 0 or tokens.Size.Size_200),
					PaddingBottom = 0
				}
				local v10

				if self.props.listItemHeight then
					v10 = tokens.Size.Size_300
				else
					v10 = tokens.Size.Size_200
				end

				v9.PaddingBottom = UDim.new(0, v10)
				local v11 = {
					Padding = createElement3("UIPadding", v9),
					TextLabel = 0
				}
				local textLabel

				if self.props.useLabelMediumSectionTitles then
					textLabel = roact.createElement(text, {
						tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
						Text = p2.required
					})
				else
					textLabel = roact.createElement("TextLabel", {
						BackgroundTransparency = 1,
						Text = p2.required,
						TextSize = tokens.FontSize.FontSize_400,
						TextColor3 = tokens.Color.Content.Emphasis.Color3,
						TextTransparency = p.Theme.TextDefault.Transparency,
						FontFace = normalizeFontFace(tokens.Typography.HeadingSmall.Font),
						TextXAlignment = Enum.TextXAlignment.Left,
						AutomaticSize = Enum.AutomaticSize.Y,
						TextWrapped = true,
						Size = UDim2.new(1, 0, 0, 0)
					})
				end

				v11.TextLabel = textLabel
				requiredTitleText = createElement2("Frame", v8, v11)
			end

			v7.RequiredTitleText = requiredTitleText

			v7.ItemsRequired = roact.createFragment(v3)
			local requiredSectionEnd

			if self.props.requiredSectionEndRef then
				requiredSectionEnd = roact.createElement("Frame", {
					LayoutOrder = getTableCount(listItems) + 1,
					Size = UDim2.new(1, 0, 0, 0),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					[roact.Ref] = self.props.requiredSectionEndRef
				})
			end

			v7.RequiredSectionEnd = requiredSectionEnd

			local optionalTitleText = separateRequiredOptional

			if optionalTitleText then
				local createElement2 = roact.createElement
				local v8 = {
					LayoutOrder = getTableCount(listItems) + 2,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					BackgroundTransparency = 1
				}

				local createElement3 = roact.createElement
				local v9 = {
					PaddingLeft = UDim.new(0, self.props.horizontalPadding or tokens.Size.Size_600),
					PaddingTop = 0,
					PaddingBottom = 0
				}
				local v10

				if self.props.listItemHeight then
					v10 = tokens.Size.Size_500
				else
					v10 = tokens.Size.Size_200
				end

				v9.PaddingTop = UDim.new(0, v10)
				local v11

				if self.props.listItemHeight then
					v11 = tokens.Size.Size_300
				else
					v11 = tokens.Size.Size_200
				end

				v9.PaddingBottom = UDim.new(0, v11)
				local v12 = {
					Padding = createElement3("UIPadding", v9),
					TextLabel = 0
				}
				local textLabel

				if self.props.useLabelMediumSectionTitles then
					textLabel = roact.createElement(text, {
						tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
						Text = p2.optional
					})
				else
					textLabel = roact.createElement("TextLabel", {
						BackgroundTransparency = 1,
						Text = p2.optional,
						TextSize = tokens.FontSize.FontSize_400,
						TextColor3 = tokens.Color.Content.Emphasis.Color3,
						TextTransparency = p.Theme.TextDefault.Transparency,
						FontFace = normalizeFontFace(tokens.Typography.HeadingSmall.Font),
						TextXAlignment = Enum.TextXAlignment.Left,
						AutomaticSize = Enum.AutomaticSize.Y,
						TextWrapped = true,
						Size = UDim2.new(1, 0, 0, 0)
					})
				end

				v12.TextLabel = textLabel
				optionalTitleText = createElement2("Frame", v8, v12)
			end

			v7.OptionalTitleText = optionalTitleText

			v7.OptionalItems = separateRequiredOptional and roact.createFragment(v4)
			return createElement(v5, v6, v7)
		end)
	end)
end

return extended
