local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")

local parent = AvatarExperienceSearch.Parent
local React = require(parent.React)
local UIBlox = require(parent.UIBlox)
local Foundation = require(parent.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace

local RoactGamepad = require(parent.RoactGamepad)
local Style = require(parent.Style)
local useDesignTokens = Style.useDesignTokens
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local RoactUtils = require(parent.RoactUtils)
local wasLastInputGamepad = RoactUtils.wasLastInputGamepad
local AXCommon = require(parent.AXCommon)

local FlexLayout = require(AvatarExperienceSearch.Components.FlexLayout)

local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local useStyle = UIBlox.Core.Style.useStyle
local useSelectionCursor = UIBlox.App.SelectionImage.useSelectionCursor
local CursorKind = UIBlox.App.SelectionImage.CursorKind

local Focusable = RoactGamepad.Focusable

local AXRecentlyViewedSearchItemsIXPTest = AXCommon.Experiments.AXRecentlyViewedSearchItemsIXPTest

local defineFastFlag = game:DefineFastFlag("AXFixConditionalUseRefSearchBar", false)
local AvatarExperienceFlags = require(parent.AvatarExperienceFlags)
local FFlagAXEnableInventorySearch = AvatarExperienceFlags.FFlagAXEnableInventorySearch

local v = {
	clear = Images["icons/actions/edit/clear_small"],
	search = Images["icons/common/search_small"]
}

local v2 = {
	cancelButtonText = "Feature.Catalog.Action.Cancel",
	placeholder = "Feature.Catalog.Search.Placeholder"
}

local function mapTokens(data)
	return {
		borderRadius = data.Radius.Medium,
		cancelButtonPadding = data.Size.Size_200,
		defaultHeight = data.Size.Size_1000,
		font = data.Typography.BodyLarge.Font,
		iconAndTextInputMargin = data.Size.Size_400,
		iconOffsetX = data.Size.Size_300,
		iconSize = data.Size.Size_400,
		inputAndCancelButtonMargin = data.Size.Size_200,
		inputBackgroundColor = data.Color.Surface.Surface_100.Color3,
		textIconColor = data.Color.Content.Emphasis.Color3,
		textIconTransparency = data.Color.Content.Emphasis.Transparency,
		textSize = data.Typography.BodyLarge.FontSize
	}
end

local function SearchBar(props, p)
	local v3 = useLocalization(v2)
	local v4 = useDesignTokens(mapTokens)
	local theme

	if FFlagAXEnableInventorySearch then
		theme = useStyle().Theme
	end

	local uiDefault

	if FFlagAXEnableInventorySearch and theme and props.useTopBarInputBackground then
		uiDefault = theme.UIDefault
	end

	local selectionImageObject = useSelectionCursor(CursorKind.InputFields)
	local selectionImageObject2 = useSelectionCursor(CursorKind.RoundedRect)
	local selectionImageObject3 = useSelectionCursor(CursorKind.RoundedRectNoInset)

	local state, setState = React.useState(props.text and props.text ~= "")

	if not (AXRecentlyViewedSearchItemsIXPTest.isEnabled() or defineFastFlag) then
		p = p or React.useRef(nil)
	end

	local nextSelectionLeft = React.useRef(nil)
	local ref = React.useRef(nil)
	local ref2 = React.useRef(false)

	local height = props.height or v4.defaultHeight
	local placeholder = props.placeholder or v3.placeholder

	local v5 = v4.iconSize + 2 * v4.iconOffsetX
	local v6 = -v5 + (not state and 0 or -v5)
	local v7 = -(v4.iconSize + v4.iconOffsetX)

	React.useEffect(function()
		if
			props.autofocus
			and (not defineFastFlag or p)
			and p.current
			and not (ref2.current or wasLastInputGamepad())
		then
			ref2.current = true
			p.current:CaptureFocus()
		end
	end, { props.autofocus })

	local function fn()
		if (not defineFastFlag or p) and p.current then
			if props.onClear then
				props.onClear(p.current.Text or "")
			end

			p.current.Text = ""

			p.current:CaptureFocus()
		end
	end

	local function fn2(p2)
		if props.onChange then
			props.onChange(p2.Text or "")
		end

		setState(p2.Text ~= "")
	end

	local function fn3(p2)
		if props.onFocus then
			props.onFocus(p2)
		end
	end

	local function fn4(p2, p3, _)
		if p3 and props.onSubmit then
			props.onSubmit(p2.Text or "")
		end
	end

	local function fn5(p2)
		if props.onSubmit then
			props.onSubmit(p2.Text or "")
		end
	end

	local createElement = React.createElement
	local v8 = { margin = v4.inputAndCancelButtonMargin, flexSlot = 0, rigidSlot = 0 }
	local createElement2 = React.createElement
	local backgroundColor

	if FFlagAXEnableInventorySearch and uiDefault then
		backgroundColor = uiDefault.Color
	else
		backgroundColor = v4.inputBackgroundColor
	end

	local v9 = {
		BackgroundColor3 = backgroundColor,
		BackgroundTransparency = not (FFlagAXEnableInventorySearch and uiDefault) and 0 or uiDefault.Transparency,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, height)
	}
	local v10 = {
		UICorner = React.createElement("UICorner", { CornerRadius = UDim.new(0, v4.borderRadius) }),
		SearchIcon = React.createElement(ImageSetLabel, {
			AnchorPoint = Vector2.new(0, 0.5),
			BackgroundTransparency = 1,
			Image = v.search,
			ImageColor3 = v4.textIconColor,
			ImageTransparency = v4.textIconTransparency,
			Position = UDim2.new(0, v4.iconOffsetX, 0.5, 0),
			Size = UDim2.fromOffset(v4.iconSize, v4.iconSize)
		}),
		SearchBox = 0,
		ClearSearchButton = 0
	}

	local createElement3 = React.createElement
	local textBox = Focusable.TextBox
	local v11 = {
		AnchorPoint = Vector2.new(0, 0.5),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClearTextOnFocus = false,
		ClipsDescendants = true,
		FontFace = normalizeFontFace(v4.font),
		OverlayNativeInput = true,
		PlaceholderColor3 = v4.textIconColor,
		PlaceholderText = placeholder,
		Position = UDim2.new(0, v5, 0.5, 0),
		ReturnKeyType = Enum.ReturnKeyType.Search,
		RichText = false,
		Size = UDim2.new(1, v6, 1, 0),
		Text = props.text or "",
		TextColor3 = v4.textIconColor,
		TextInputType = Enum.TextInputType.NoSuggestions,
		TextSize = v4.textSize,
		TextTransparency = v4.textIconTransparency,
		TextWrapped = false,
		TextXAlignment = Enum.TextXAlignment.Left,
		[React.Change.Text] = fn2,
		[React.Event.Focused] = fn3,
		[React.Event.FocusLost] = fn4,
		[React.Event.ReturnPressedFromOnScreenKeyboard] = fn5,
		[React.Tag] = "data-testid=AvatarExperienceSearch_SearchBar_TextBox",
		ref = p,
		SelectionImageObject = selectionImageObject,
		NextSelectionDown = props.nextSelectionDown,
		NextSelectionUp = props.nextSelectionUp
	}
	local nextSelectionRight

	if state then
		nextSelectionRight = nextSelectionLeft
	elseif props.showCancelButton then
		nextSelectionRight = ref
	end

	v11.NextSelectionRight = nextSelectionRight
	v10.SearchBox = createElement3(textBox, v11)
	local clearSearchButton

	if state then
		local createElement4 = React.createElement
		local v12 = Focusable[ImageSetButton]
		local v13 = {
			AnchorPoint = Vector2.new(0, 0.5),
			BackgroundTransparency = 1,
			Image = v.clear,
			ImageColor3 = v4.textIconColor,
			ImageTransparency = v4.textIconTransparency,
			Position = UDim2.new(1, v7, 0.5, 0),
			Size = UDim2.fromOffset(v4.iconSize, v4.iconSize),
			[React.Event.Activated] = fn,
			[React.Tag] = "data-testid=AvatarExperienceSearch_SearchBar_ClearButton",
			SelectionImageObject = selectionImageObject2,
			NextSelectionDown = props.nextSelectionDown,
			NextSelectionUp = props.nextSelectionUp,
			NextSelectionLeft = p
		}

		if not props.showCancelButton then
			ref = nil
		end

		v13.NextSelectionRight = ref
		clearSearchButton = createElement4(v12, v13)
	else
		clearSearchButton = state
	end

	v10.ClearSearchButton = clearSearchButton
	v8.flexSlot = createElement2("Frame", v9, v10)
	local rigidSlot

	if props.showCancelButton then
		local createElement4 = React.createElement
		local textButton = Focusable.TextButton
		local v12 = {
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			FontFace = normalizeFontFace(v4.font),
			Size = UDim2.new(0, 0, 0, height),
			Text = v3.cancelButtonText,
			TextColor3 = v4.textIconColor,
			TextSize = v4.textSize,
			TextTransparency = v4.textIconTransparency,
			TextXAlignment = Enum.TextXAlignment.Center,
			[React.Event.Activated] = props.onCancel,
			[React.Tag] = "data-testid=AvatarExperienceSearch_SearchBar_CancelButton",
			SelectionImageObject = selectionImageObject3,
			NextSelectionDown = props.nextSelectionDown,
			NextSelectionUp = props.nextSelectionUp
		}

		if not state then
			nextSelectionLeft = p
		end

		v12.NextSelectionLeft = nextSelectionLeft
		rigidSlot = createElement4(textButton, v12, {
			Padding = React.createElement("UIPadding", {
				PaddingRight = UDim.new(0, v4.cancelButtonPadding),
				PaddingLeft = UDim.new(0, v4.cancelButtonPadding)
			})
		})
	end

	v8.rigidSlot = rigidSlot
	return createElement(FlexLayout, v8)
end

return React.forwardRef(SearchBar)
