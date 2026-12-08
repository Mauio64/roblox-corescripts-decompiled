local HttpService = game:GetService("HttpService")
local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)

local expandableTextArea = UIBlox.App.Text.ExpandableTextArea
local getCanExpand = UIBlox.Core.Text.ExpandableText.GetCanExpand
local useDesignTokens = require("@game/CorePackages/Workspace/Packages/Style").useDesignTokens
local retrievalStatus = UIBlox.App.Loading.Enum.RetrievalStatus
local styledTextLabel = UIBlox.App.Text.StyledTextLabel
local useStyle = UIBlox.Core.Style.useStyle

local useLocalization = require("@game/CorePackages/Workspace/Packages/Localization").Hooks.useLocalization

local getTextSize = require("@game/CorePackages/Workspace/Packages/Style").GetTextSize

local module = require("@luauforge/deferred/gUP")

local module2 = require("@luauforge/deferred/gUR")
local contentThresholdImpressionsDetector = require("@luauforge/bundled/ezb").ContentThresholdImpressionsDetector
local module3 = require("@luauforge/bundled/fOP")
local defineFastFlag = game:DefineFastFlag("LuaAppFixDescriptionImpressionExpanded", false)

local Foundation = require(CorePackages.Packages.Foundation)
local useCursor = Foundation.Hooks.useCursor

local v5 = { 0.01, 0.5, 1 }

local function NOOP_NEEDED_FOR_SELECTION() end

return function(props)
	local v6 = useCursor("RoundedRect")
	local v7 = useStyle()
	local v8 = useLocalization({
		DescriptionTitle = "Feature.ExperienceDetails.Body.DescriptionTitle"
	})

	local v9 = module3(function(p2)
		return p2.enableExperienceDetailsPanel()
	end)

	local v10 = useDesignTokens(function(p2)
		if p2 then
			return p2.LuaApps.ExperienceDetails.PanelWidthScale
		end

		return 1
	end)

	local v11 = useDesignTokens(function(p2)
		if p2 then
			return p2.LuaApps.ExperienceDetails.PanelInnerPadding
		end

		return 0
	end)

	local v12 = props.dataStatus == retrievalStatus.Done
	local v13 = props.descriptionText and #props.descriptionText > 0

	local v14 = useDesignTokens(function(p2)
		return p2.Typography.BodyLarge
	end)

	local v15 = useDesignTokens(function(p2)
		return p2.Typography.HeadingSmall
	end)

	local lineHeight = v14.LineHeight
	local fontSize = v14.FontSize
	local font = v14.Font

	local state, setState = React.useState(0)
	local v16 = state * v10
	local v17 = React.useMemo(function()
		if not v13 then
			return 0
		end

		local textSize = getTextSize(props.descriptionText, fontSize, font, Vector2.new(v16, 1e999))

		if props.expandable then
			return textSize.Y
		end

		return textSize.Y * lineHeight
	end, {
		props.descriptionText,
		fontSize,
		font,
		v16,
		lineHeight,
		props.expandable,
		v13
	})

	local ref = React.useRef(false)
	local v18 = React.useCallback(function()
		ref.current = not ref.current
	end)

	local v19 = if defineFastFlag then React.useRef(nil) else nil

	local useCallback = React.useCallback
	local function fn(items)
		local v20 = nil

		if defineFastFlag and props.expandable then
			local x = v19.current and v19.current.AbsoluteSize.X or 0

			if x > 0 then
				v20 = getCanExpand(v7.Font, x, props.descriptionText, 3)
			end
		end

		for k, item in items do
			local v22 = {
				impressionThreshold = item * 100,
				isButtonExpanded = 0,
				interactionUuid = 0,
				contentType = "description",
				pageContext = 0,
				itemId = 0,
				componentType = 0
			}
			local current

			if defineFastFlag then
				if v20 then
					current = ref.current
				end
			elseif props.expandable then
				current = ref.current
			end

			v22.isButtonExpanded = current

			v22.interactionUuid = HttpService:GenerateGUID(false)

			v22.pageContext = props.pageContext
			v22.itemId = tonumber(props.universeId)
			v22.componentType = props.componentType or "unknown"
			module2(v22)
		end
	end

	local descriptionText = if defineFastFlag then props.descriptionText else nil

	local expandable = props.expandable
	local componentType = props.componentType
	local pageContext = props.pageContext
	local universeId = props.universeId
	local v22 = if defineFastFlag then v7.Font else nil
	local v23 = useCallback(fn, {
		descriptionText,
		ref,
		expandable,
		componentType,
		pageContext,
		universeId,
		v22
	})

	local formatted = `ExperienceDescription_{props.universeId}_{props.componentType}_{props.pageContext}`

	if not defineFastFlag then
		v19 = React.useRef(nil)
	end

	local ref2 = React.useRef(nil)
	React.useEffect(function()
		if ref2.current then
			setState(ref2.current.AbsoluteSize.X)
		end
	end)

	if not (v12 and v13) then
		return nil
	end

	local v24

	if props.expandable then
		v24 = React.createElement(expandableTextArea, {
			Text = props.descriptionText,
			compactNumberOfLines = 3,
			padding = Vector2.new(0, 0),
			gradientColor = v7.Theme.BackgroundContrast.Color,
			onClick = v18
		})
	else
		local createElement = React.createElement
		local v26 = {
			text = props.descriptionText,
			size = UDim2.new(v10, 0, 0, v17),
			textYAlignment = Enum.TextYAlignment.Top,
			fontStyle = v14,
			colorStyle = v7.Theme.TextDefault,
			automaticSize = 0,
			lineHeight = 0,
			richText = false,
			fluidSizing = false
		}
		local v27 = if not v9 then Enum.AutomaticSize.Y else nil
		v26.automaticSize = v27
		v26.lineHeight = lineHeight
		v24 = createElement(styledTextLabel, v26)
	end

	local createElement = React.createElement
	local v26 = {
		ref = ref2,
		[React.Change.AbsoluteSize] = function(p2)
			setState(p2.AbsoluteSize.X)
		end,
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		LayoutOrder = props.LayoutOrder,
		Selectable = true,
		[React.Event.SelectionGained] = NOOP_NEEDED_FOR_SELECTION,
		SelectionImageObject = v6
	}

	local v27 = if v9 then React.createElement("UIPadding", {
		PaddingLeft = UDim.new(0, v11),
		PaddingTop = UDim.new(0, v11),
		PaddingRight = UDim.new(0, v11),
		PaddingBottom = UDim.new(0, v11)
	}) else nil
	local children = {
		Padding = v27,
		UIListLayout = React.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Vertical,
			Padding = UDim.new(0, props.listPadding or 24)
		}),
		Title = 0,
		Description = 0,
		ContentThresholdImpressionsDetector = 0
	}

	local v28 = if not v9 then React.createElement(styledTextLabel, {
		text = props.headerText or v8.DescriptionTitle,
		size = UDim2.fromScale(1, 0),
		fontStyle = v15,
		colorStyle = v7.Theme.TextEmphasis,
		automaticSize = Enum.AutomaticSize.Y,
		richText = false,
		fluidSizing = false
	}) else nil
	children.Title = v28

	children.Description = React.createElement("Frame", {
		ref = v19,
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		LayoutOrder = 2
	}, { Body = v24 })

	children.ContentThresholdImpressionsDetector = React.createElement(contentThresholdImpressionsDetector, {
		containerRef = v19,
		fullContentHeight = v17,
		thresholds = v5,
		impressionsTag = formatted,
		sendImpressions = v23,
		viewportBoundsOffset = props.viewportBoundsOffset
	})
	local element = createElement("Frame", v26, children)

	if v9 then
		return React.createElement(module, {
			title = props.headerText or v8.DescriptionTitle,
			onFocusChanged = props.onFocusChanged
		}, element)
	end

	return element
end
