local module = require("@luauforge/bundled/eaA")
local module2 = require("@luauforge/bundled/ecj")
local module3 = require("@luauforge/bundled/eca")

local module4 = require("@luauforge/bundled/eck")
local module5 = require("@luauforge/bundled/ecm")
local module6 = require("@luauforge/bundled/ecA")
local module7 = require("@luauforge/bundled/ecw")

local useStyle = module2.Core.Style.useStyle
local categoryMenuButtonsLocationEnum = module3.CategoryMenuButtonsLocationEnum

local function LegacyCatalogCategoryMenu(props, p2)
	local theme = useStyle().Theme

	local subcategories = props.subcategories
	local v5 = not (subcategories == nil) and #subcategories > 0

	local buttonsLocation = props.buttonsLocation or categoryMenuButtonsLocationEnum.SubcategoriesStart
	local v6 = buttonsLocation == categoryMenuButtonsLocationEnum.CategoriesStart
		or buttonsLocation == categoryMenuButtonsLocationEnum.CategoriesEnd
	local buttons = props.buttons
	local v7 = not v6

	if v7 then
		v7 = not (buttons == nil) and #buttons > 0
	end

	local activeCategoryId = props.activeCategoryId

	local activeSubcategoryId = if props.activeSubcategoryId ~= "" then props.activeSubcategoryId else nil
	local onCategoryActivated = props.onCategoryActivated
	local onSubcategoryActivated = props.onSubcategoryActivated

	local v8 = module.useCallback(function(p3)
		if p3 == activeCategoryId and activeSubcategoryId == nil then
			return
		end

		if onCategoryActivated then
			onCategoryActivated(p3)
		end
	end, { activeCategoryId, activeSubcategoryId, onCategoryActivated })

	local v9 = module.useCallback(function(p3)
		if p3 == activeSubcategoryId then
			return
		end

		if onSubcategoryActivated then
			onSubcategoryActivated(p3)
		end
	end, { activeSubcategoryId, onSubcategoryActivated })

	local children = {}
	local v10

	if v7 and buttons then
		local v11 = buttonsLocation == categoryMenuButtonsLocationEnum.SubcategoriesEnd and 2000 or 0

		v10 = #buttons * (module4.SUB_ROW_BUTTON_LEFT_PADDING + module4.SUB_ROW_BUTTON_WIDTH)

		for k, button in buttons do
			children[`Button-{button.id}`] = module.createElement(module7, {
				button = button,
				layoutOrder = v11 + k,
				testId = `--economy-avatar-experience-icon-button-menu-subcategory-{button.id}`
			})
		end
	else
		v10 = 0
	end

	local children2 = {
		Layout = module.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center
		}),
		ContentFrame = 0
	}

	local createElement = module.createElement
	local v12 = {
		Size = UDim2.new(1, -v10, 1, 0),
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		LayoutOrder = 1000
	}

	local createElement2 = module.createElement
	local v15 = {
		layoutOrder = 1,
		navHeight = module4.SUB_NAV_HEIGHT,
		activeCategoryId = activeCategoryId,
		subcategories = 0,
		activeSubcategoryId = 0,
		onSubcategoryActivated = 0
	}

	if not v5 then
		subcategories = nil
	end

	v15.subcategories = subcategories
	v15.activeSubcategoryId = activeSubcategoryId
	v15.onSubcategoryActivated = v9
	children2.ContentFrame = createElement("Frame", v12, {
		SubNavigation = createElement2(module6, v15)
	})

	for k, child in children do
		children2[k] = child
	end

	local v16 = not (v5 or v7) and 0 or module4.SUB_NAV_HEIGHT

	local createElement3 = module.createElement
	local v18 = {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Position = props.Position,
		BackgroundColor3 = theme.BackgroundContrast.Color,
		BackgroundTransparency = theme.BackgroundContrast.Transparency,
		BorderSizePixel = 0,
		LayoutOrder = props.LayoutOrder,
		ZIndex = props.ZIndex or 3,
		ref = p2
	}

	local children3 = {
		Layout = module.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder
		}),
		MainNavigation = 0,
		SubNavigationRow = 0
	}

	local createElement4 = module.createElement
	local v20 = {
		layoutOrder = 1,
		navHeight = module4.MAIN_NAV_HEIGHT,
		zIndex = 1,
		categories = props.categories,
		activeCategoryId = activeCategoryId,
		onCategoryActivated = v8,
		subcategorySelected = 0,
		supportButtons = 0,
		buttons = 0
	}

	if activeSubcategoryId == nil then
		v5 = false
	end

	v20.subcategorySelected = v5
	v20.supportButtons = v6

	if not v6 then
		buttons = nil
	end

	v20.buttons = buttons
	children3.MainNavigation = createElement4(module5, v20)

	children3.SubNavigationRow = module.createElement(
		"Frame",
		{
			Size = UDim2.new(1, 0, 0, v16),
			BorderSizePixel = 0,
			BackgroundTransparency = 1,
			LayoutOrder = 2
		},
		children2
	)
	return createElement3("Frame", v18, children3)
end

return module.memo(module.forwardRef(LegacyCatalogCategoryMenu))
