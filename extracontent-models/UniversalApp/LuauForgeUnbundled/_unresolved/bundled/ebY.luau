local module = require("@luauforge/bundled/eaA")
local module2 = require("@luauforge/bundled/ebZ")

local module3 = require("@luauforge/bundled/ebz")
local module4 = require("@luauforge/bundled/eaF")
local module5 = require("@luauforge/bundled/eca")
local module6 = require("@luauforge/bundled/ecb")
local mutedError = require("@luauforge/bundled/ecc").mutedError
local module7 = require("@luauforge/bundled/eaG")
local module8 = require("@luauforge/bundled/ecd")

local module9 = require("@luauforge/bundled/ece")

local module10 = require("@luauforge/bundled/ecf")

local module11 = require("@luauforge/bundled/ecg")

local module12 = require("@luauforge/bundled/ech")

local categoryMenu = module5.CategoryMenu
local sduiErrorType = module7.SduiErrors.SduiErrorType
local useSelectorSignal = module3.Hooks.useSelectorSignal

local fFlagAXMigrateAllTabToSduiDev = module4.FFlagAXMigrateAllTabToSduiDev
local fFlagAXCategoryMenuButtonsFromCategoryData = module4.FFlagAXCategoryMenuButtonsFromCategoryData
local fFlagAXSduiCatalogLegacyCategoryMenu = module4.FFlagAXSduiCatalogLegacyCategoryMenu

local v5 = if fFlagAXSduiCatalogLegacyCategoryMenu then require("@luauforge/bundled/eci") else nil

local set = {}

for k, v6 in module6.Enums.IconName do
	set[k] = true

	if typeof(v6) == "string" then
		set[v6] = true
	end
end

local function wrapZeroArgAction(callback)
	return function()
		if typeof(callback) == "function" then
			callback(nil, nil, nil)
		else
			mutedError(`Expected function, got {typeof(callback)}`)
		end
	end
end

local function mapButtons(buttons, sduiContext, p2, items)
	if not buttons then
		return nil
	end

	local set2

	if items then
		set2 = {}

		for k, item in items do
			set2[item] = true
		end
	end

	local clones = {}

	for k, item in buttons do
		if not (not set2 or set2[item.id]) then
			continue
		end

		if set[item.icon] then
			local clone = table.clone(item)
			local onActivated = item.onActivated

			function clone.onActivated()
				if typeof(onActivated) == "function" then
					onActivated(nil, nil, nil)
				else
					mutedError(`Expected function, got {typeof(onActivated)}`)
				end
			end
			local v6 = if p2 then p2[item.icon] else nil

			if v6 and v6 > 0 then
				clone.badgeCount = v6
			end

			table.insert(clones, clone)
		else
			sduiContext.dependencies.logger.reportError(
				sduiErrorType.InvalidProps,
				{
					name = "CatalogCategoryMenu",
					message = `Skipping button "{item.id}": unknown icon "{item.icon}"`
				},
				sduiContext.appPage
			)
		end
	end

	return clones
end

local function mapTooltips(tooltips)
	if not tooltips then
		return nil
	end

	local clones = {}

	for k, item in tooltips do
		local clone = table.clone(item)

		if clone.actions then
			local clones2 = {}

			for k2, action in clone.actions do
				local clone2 = table.clone(action)
				local onActivated = clone2.onActivated

				function clone2.onActivated()
					if typeof(onActivated) == "function" then
						onActivated(nil, nil, nil)
					else
						mutedError(`Expected function, got {typeof(onActivated)}`)
					end
				end
				clones2[k2] = clone2
			end

			clone.actions = clones2
		end

		if clone.onClose then
			local onClose = clone.onClose

			function clone.onClose()
				if typeof(onClose) == "function" then
					onClose(nil, nil, nil)
				else
					mutedError(`Expected function, got {typeof(onClose)}`)
				end
			end
		end

		clones[k] = clone
	end

	return clones
end

local function SduiCatalogCategoryMenu(props)
	local v6 = module8()
	local v7 = module2.useSignalState(v6.activeCategoryId)
	local v8 = module2.useSignalState(v6.activeSubcategoryId)
	local v9

	if fFlagAXMigrateAllTabToSduiDev then
		local v10 = useSelectorSignal(module12)
		local v11 = module2.useSignalState(v10)
		v9 = module.useMemo(function()
			if v11 and v11 > 0 then
				return {
					ThreeSlidersHorizontal = v11,
					[module6.Enums.IconName.ThreeSlidersHorizontal] = v11
				}
			end

			return nil
		end, { v11 })
	else
		v9 = nil
	end

	local v10

	if fFlagAXMigrateAllTabToSduiDev then
		v10 = module.useMemo(function()
			if v7 == nil or v8 == nil then
				return nil
			end

			local flag = false

			for k, category in props.categories do
				if category.id == v7 then
					return nil
				end

				if category.id == v8 then
					flag = true
				end
			end

			if flag then
				return v8
			end

			return nil
		end, { v7, v8, props.categories })
	end

	local v11 = v10 or v7 or props.activeCategoryId

	local v12 = module9(v11)

	local v13 = module10(v11)

	local v14 = if v10 == nil then v8 else nil

	local v15 = {
		activeCategoryId = v11,
		activeSubcategoryId = v14 or v13 or props.activeSubcategoryId,
		categories = props.categories,
		buttonsLocation = props.buttonsLocation
	}

	v15.onCategoryActivated = module.useCallback(function(p2)
		if typeof(props.onCategoryActivated) == "function" then
			props.onCategoryActivated(nil, nil, { categoryId = p2 })
		end
	end, { props.onCategoryActivated })

	v15.onSubcategoryActivated = module.useCallback(function(p2)
		if typeof(props.onSubcategoryActivated) == "function" then
			props.onSubcategoryActivated(nil, nil, { subcategoryId = p2 })
		end
	end, { props.onSubcategoryActivated })
	local v16

	if fFlagAXCategoryMenuButtonsFromCategoryData then
		if v14 then
			v13 = v14
		elseif not v13 then
			v13 = if v11 == props.activeCategoryId then props.activeSubcategoryId else nil
		end

		v16 = module11(v11, v13)
	else
		v16 = nil
	end

	v15.buttons = module.useMemo(function()
		return mapButtons(props.buttons, props.sduiContext, v9, v16)
	end, { props.buttons, props.sduiContext, v9, v16 })

	v15.tooltips = module.useMemo(function()
		return mapTooltips(props.tooltips)
	end, { props.tooltips })

	v15.subcategories = module.useMemo(function()
		return v12
	end, { v12 })

	return module.createElement(if fFlagAXSduiCatalogLegacyCategoryMenu then v5 else categoryMenu, v15)
end

return module.memo(SduiCatalogCategoryMenu)
