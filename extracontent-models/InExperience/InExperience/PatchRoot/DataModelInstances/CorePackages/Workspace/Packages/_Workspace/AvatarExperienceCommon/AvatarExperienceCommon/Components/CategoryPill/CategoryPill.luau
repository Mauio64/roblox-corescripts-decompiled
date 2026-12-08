local UserGameSettings = UserSettings():GetService("UserGameSettings")

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")

local parent = AvatarExperienceCommon.Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)

local useTokens = Foundation.Hooks.useTokens

local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization

local AvatarExperienceFlags = require(parent.AvatarExperienceFlags)
local FFlagAXCategoryPillPositionAnimation = AvatarExperienceFlags.FFlagAXCategoryPillPositionAnimation
local FFlagAXCatalogCategoriesSDUI = AvatarExperienceFlags.FFlagAXCatalogCategoriesSDUI

local useCategoryPillColorAnimation = require(AvatarExperienceCommon.Hooks.useCategoryPillColorAnimation)

local v = not UserGameSettings.ReducedMotion

local function CategoryPill(props)
	local v2 = useTokens()
	local title

	if not (FFlagAXCatalogCategoriesSDUI and props.localizedTitle) then
		title = props.title
	end

	local v3 = useLocalization({ title = title })

	local pillIndex = props.pillIndex
	local navButtonRefs = props.navButtonRefs
	local categories = props.categories

	local ref = React.useRef(nil)

	if props.pillRef then
		ref = props.pillRef
	end

	local v4

	if v then
		v4 = useCategoryPillColorAnimation(props.isChecked)
	end

	React.useEffect(function()
		if ref.current then
			props.categoryButtonRefs[props.id] = ref
			props.navButtonRefs[pillIndex] = ref
		end
	end, {})

	local v5 = v2.Color.ActionStandard

	if props.isChecked and not props.isSubcategory then
		v5 = v2.Color.ActionSubEmphasis
	end

	local createElement = React.createElement
	local view = Foundation.View
	local v6 = {
		tag = "auto-xy radius-circle padding-small align-x-center align-y-center",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 0, 0.5, 0),
		Size = UDim2.new(0, 0, 0, v2.Size.Size_800),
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
	local backgroundStyle

	if props.isSubcategory or v4 == nil then
		backgroundStyle = v5.Background
	else
		backgroundStyle = v4.animatedBackgroundStyle
	end

	v6.backgroundStyle = backgroundStyle

	v6.onActivated = props.onActivated
	v6.LayoutOrder = props.layoutOrder or nil
	v6.ref = ref
	local nextSelectionLeft

	if not (FFlagAXCategoryPillPositionAnimation or not (pillIndex > 1)) then
		nextSelectionLeft = navButtonRefs[pillIndex - 1] or nil
	end

	v6.NextSelectionLeft = nextSelectionLeft
	local nextSelectionRight

	if not FFlagAXCategoryPillPositionAnimation then
		nextSelectionRight = pillIndex < #categories and navButtonRefs[pillIndex + 1] or nil
	end

	v6.NextSelectionRight = nextSelectionRight
	local isDisabled

	if FFlagAXCategoryPillPositionAnimation then
		isDisabled = not props.isSelectable
	end

	v6.isDisabled = isDisabled
	v6.selection = FFlagAXCategoryPillPositionAnimation and { Selectable = props.isSelectable } or nil

	v6.stroke = props.isSubcategory
		and props.isChecked
		and {
			Color = v2.Color.System.Contrast.Color3,
			Transparency = v2.Color.System.Contrast.Transparency,
			Thickness = 1
		}
		or nil

	local createElement2 = React.createElement
	local text = Foundation.Text
	local text2

	if FFlagAXCatalogCategoriesSDUI and props.localizedTitle then
		text2 = props.localizedTitle
	else
		text2 = v3.title
	end

	local textStyle

	if props.isSubcategory or v4 == nil then
		textStyle = v5.Foreground
	else
		textStyle = v4.animatedTextStyle
	end

	return createElement(view, v6, {
		PillText = createElement2(text, {
			Text = text2,
			textStyle = textStyle,
			fontStyle = v2.Typography.CaptionLarge,
			tag = "auto-xy text-align-x-center text-align-y-center text-no-wrap padding-x-xsmall text-truncate-end"
		})
	})
end

return CategoryPill
