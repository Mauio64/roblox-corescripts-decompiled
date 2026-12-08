local module = require("@luauforge/bundled/gzZ")
local module2 = require("@luauforge/bundled/gDR")
local foundationAccountRow = require("@luauforge/bundled/gHN").FoundationAccountRow

require("@luauforge/bundled/gHK")

local view = module2.View
local text = module2.Text
local button = module2.Button
local buttonVariant = module2.Enums.ButtonVariant
local inputSize = module2.Enums.InputSize

local function renderAccount(model, props, k)
	local element = module.createElement(foundationAccountRow, {
		userId = props.userId,
		primaryText = props.primaryText,
		secondaryText = props.secondaryText,
		onActivated = model.isMultiple and function()
			model.onSelect(props.userId)
		end or nil,
		testId = `sso-account-link-account-{props.userId}`
	})

	if model.isMultiple then
		return module.createElement(view, {
			LayoutOrder = k,
			tag = {
				["size-full-0 auto-y radius-medium"] = true,
				["stroke-standard stroke-system-contrast"] = props.isSelected,
				["stroke-standard stroke-emphasis"] = not props.isSelected
			},
			testId = `sso-account-link-account-{props.userId}--{props.isSelected and "selected" or "unselected"}`
		}, { Row = element })
	end

	return module.createElement(view, { LayoutOrder = k, tag = "size-full-0 auto-y" }, {
		Row = element
	})
end

local function ChooseAccountContent(props)
	local model = props.model
	local v5 = {}

	for k, account in model.accounts do
		v5[`Account{account.userId}`] = renderAccount(model, account, k)
	end

	local isContinueDisabled = model.isContinueDisabled or props.isPending and not model.isContinueLoading

	local createElement = module.createElement
	local v7 = {
		LayoutOrder = props.layoutOrder,
		tag = "col gap-xlarge size-full-0 auto-y",
		testId = "sso-account-link-choose-account"
	}

	local v8 = {
		Body = module.createElement(text, {
			Text = model.body,
			tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
			LayoutOrder = 1,
			testId = "sso-account-link-body"
		}),
		Accounts = module.createElement(
			view,
			{ tag = "col gap-small size-full-0 auto-y", LayoutOrder = 2 },
			v5
		),
		Actions = 0
	}

	local createElement2 = module.createElement

	local createElement3 = module.createElement
	local v12 = {
		text = model.continueText,
		variant = 0,
		size = 0,
		width = 0,
		isDisabled = 0,
		isLoading = 0,
		onActivated = 0,
		LayoutOrder = 1,
		testId = "sso-account-link-continue"
	}
	local v13 = if isContinueDisabled then buttonVariant.Standard else buttonVariant.Emphasis
	v12.variant = v13
	v12.size = inputSize.Medium
	v12.width = UDim.new(1, 0)
	v12.isDisabled = isContinueDisabled
	v12.isLoading = model.isContinueLoading
	v12.onActivated = model.onContinue
	local children = {
		Continue = createElement3(button, v12),
		CreateNew = module.createElement(button, {
			text = model.createText,
			variant = buttonVariant.Standard,
			size = inputSize.Medium,
			width = UDim.new(1, 0),
			isDisabled = props.isPending and not model.isCreateLoading,
			isLoading = model.isCreateLoading,
			onActivated = model.onCreateNew,
			LayoutOrder = 2,
			testId = "sso-account-link-create-new"
		}),
		Error = 0
	}

	local v14 = if model.errorText then module.createElement(text, {
		Text = model.errorText,
		tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-alert",
		LayoutOrder = 3,
		testId = "sso-account-link-error"
	}) else nil
	children.Error = v14
	v8.Actions = createElement2(
		view,
		{ tag = "col gap-small size-full-0 auto-y", LayoutOrder = 3 },
		children
	)
	return createElement(view, v7, v8)
end

return ChooseAccountContent
