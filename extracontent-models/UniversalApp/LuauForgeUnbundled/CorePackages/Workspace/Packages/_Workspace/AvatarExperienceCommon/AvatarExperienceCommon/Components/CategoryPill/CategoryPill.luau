local UserGameSettings = UserSettings():GetService("UserGameSettings")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceCommon/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceCommon/Foundation")

local useTokens = Foundation.Hooks.useTokens

local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceCommon/Localization").Hooks.useLocalization

local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceCommon/AvatarExperienceFlags")
local fFlagAXCategoryPillPositionAnimation = AvatarExperienceFlags.FFlagAXCategoryPillPositionAnimation
local fFlagAXCatalogCategoriesSDUI = AvatarExperienceFlags.FFlagAXCatalogCategoriesSDUI

local useCategoryPillColorAnimation = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceCommon/AvatarExperienceCommon/Hooks/useCategoryPillColorAnimation")

local v5 = not UserGameSettings.ReducedMotion

local function CategoryPill(props)
	local v6 = useTokens()

	local v9 = if not (fFlagAXCatalogCategoriesSDUI and props.localizedTitle) then props.title else nil
	local v10 = useLocalization({ title = v9 })

	local pillIndex = props.pillIndex
	local navButtonRefs = props.navButtonRefs
	local categories = props.categories

	local v11 = React.useRef(nil)

	if props.pillRef then
		v11 = props.pillRef
	end

	local v12 = if v5 then useCategoryPillColorAnimation(props.isChecked) else nil

	React.useEffect(function()
		if v11.current then
			props.categoryButtonRefs[props.id] = v11
			props.navButtonRefs[pillIndex] = v11
		end
	end, {})

	local v13 = v6.Color.ActionStandard

	if props.isChecked and not props.isSubcategory then
		v13 = v6.Color.ActionSubEmphasis
	end

	local createElement = React.createElement
	local view = Foundation.View
	local v14 = {
		tag = "auto-xy radius-circle padding-small align-x-center align-y-center",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 0, 0.5, 0),
		Size = UDim2.new(0, 0, 0, v6.Size.Size_800),
		backgroundStyle = 0,
		onActivated = 0,
		LayoutOrder = 0,
		ref = 0,
		NextSelectionLeft = 0,
		NextSelectionRight = 0,
		isDisabled = 0,
		selection = 0,
		stroke = 0
	}
	local v15 = if props.isSubcategory or v12 == nil then v13.Background else v12.animatedBackgroundStyle
	v14.backgroundStyle = v15

	v14.onActivated = props.onActivated
	v14.LayoutOrder = props.layoutOrder or nil
	v14.ref = v11

	local v16 = if not fFlagAXCategoryPillPositionAnimation and pillIndex > 1 then navButtonRefs[pillIndex - 1] or nil else nil
	v14.NextSelectionLeft = v16

	local v17 = if not fFlagAXCategoryPillPositionAnimation then pillIndex < #categories and navButtonRefs[pillIndex + 1] or nil else nil
	v14.NextSelectionRight = v17

	local v18 = if fFlagAXCategoryPillPositionAnimation then not props.isSelectable else nil
	v14.isDisabled = v18
	v14.selection = fFlagAXCategoryPillPositionAnimation and {
		Selectable = props.isSelectable
	} or nil

	v14.stroke = props.isSubcategory
		and props.isChecked
		and {
			Color = v6.Color.System.Contrast.Color3,
			Transparency = v6.Color.System.Contrast.Transparency,
			Thickness = 1
		}
		or nil

	local createElement2 = React.createElement
	local text = Foundation.Text
	local v21 = if fFlagAXCatalogCategoriesSDUI and props.localizedTitle then props.localizedTitle else v10.title
	local v22 = if props.isSubcategory or v12 == nil then v13.Foreground else v12.animatedTextStyle
	return createElement(view, v14, {
		PillText = createElement2(text, {
			Text = v21,
			textStyle = v22,
			fontStyle = v6.Typography.CaptionLarge,
			tag = "auto-xy text-align-x-center text-align-y-center text-no-wrap padding-x-xsmall text-truncate-end"
		})
	})
end

return CategoryPill
