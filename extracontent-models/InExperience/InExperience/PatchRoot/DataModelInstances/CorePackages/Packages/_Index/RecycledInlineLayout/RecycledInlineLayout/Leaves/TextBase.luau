local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local parent = RecycledInlineLayout.Parent

local React = require(parent.React)

local RichText = require(RecycledInlineLayout.Utils.RichText)
local SplitText = require(RecycledInlineLayout.Utils.SplitText)
require(RecycledInlineLayout.Types)
local getFontFace = require(RecycledInlineLayout.Utils.getFontFace)

local function fontSizeOf(p) -- 4 equivalent calls inferred from this helper
	if p.fontStyle and p.fontStyle.FontSize then
		return p.fontStyle.FontSize
	end

	return 16
end

local function measureString(p, p2: string, p3)
	local fontFace = getFontFace(p.fontStyle)
	local v = fontSizeOf(p) -- inferred equivalent call

	if RichText.hasTags(p.EngineTags) then
		return p3.measureText(RichText.format(p2, p.EngineTags), fontFace, v, true)
	end

	return p3.measureText(p2, fontFace, v)
end

local function measure(p, p2) -- 1 equivalent call inferred from this helper
	return measureString(p, p.Text or "", p2)
end

local function foundationTextPadding(p, p2)
	if not (p and p.FontSize and p.LineHeight) then
		p = p2 and p2.Typography and p2.Typography.BodyLarge
	end

	if p == nil or p.FontSize == nil or p.LineHeight == nil then
		return 0
	end

	return p.FontSize * (p.LineHeight - 1) / 2
end

local function withFoundationPadding(vector2: Vector2, fontStyle, p) -- 1 equivalent call inferred from this helper
	local tokens = p.tokens

	if not (fontStyle and fontStyle.FontSize and fontStyle.LineHeight) then
		fontStyle = tokens and tokens.Typography and tokens.Typography.BodyLarge
	end

	return vector2 + Vector2.new(
		0,
		((fontStyle == nil or fontStyle.FontSize == nil or fontStyle.LineHeight == nil) and 0 or fontStyle.FontSize * (fontStyle.LineHeight - 1) / 2) * 2
	)
end

local function withText(p, text: string) -- 4 equivalent calls inferred from this helper
	local clone = table.clone(p)
	clone.Text = text
	return clone
end

local font = Font.fromEnum(Enum.Font.BuilderSans)

local function withDefaultColor(textStyle, p) -- 2 equivalent calls inferred from this helper
	local default = p.Color.Content.Default
	return textStyle:map(function(p2)
		local color

		if p2 and p2.Color3 ~= nil then
			color = p2.Color3
		else
			color = default.Color3
		end

		local transparency

		if p2 and p2.Transparency ~= nil then
			transparency = p2.Transparency
		else
			transparency = default.Transparency
		end

		return { Color3 = color, Transparency = transparency }
	end)
end

local function fontFaceOf(object)
	return object:map(function(p)
		return getFontFace(p) or font
	end)
end

local function fontSizeBinding(object)
	return object:map(function(p)
		return if p and p.FontSize then p.FontSize else 16
	end)
end

local function lineHeightOf(p)
	if p.fontStyle and p.fontStyle.LineHeight then
		return p.fontStyle.LineHeight
	end

	return 1
end

local function colorHex(color3: Color3) -- 2 equivalent calls inferred from this helper
	return string.format(
		"#%02X%02X%02X",
		math.round(color3.R * 255),
		math.round(color3.G * 255),
		(math.round(color3.B * 255))
	)
end

local function strokeTag(strokeStyle, strokeThickness: number?)
	if strokeStyle == nil then
		return nil
	end

	local attributes = {
		thickness = tostring(strokeThickness or 1),
		transparency = tostring(strokeStyle.Transparency or 0)
	}

	if strokeStyle.Color3 ~= nil then
		attributes.color = colorHex(strokeStyle.Color3) -- inferred equivalent call
	end

	return { name = "stroke", attributes = attributes }
end

local function content(text: string, engineTags, p)
	local v

	if RichText.hasTags(engineTags) then
		v = RichText.format(text, engineTags)
	else
		v = RichText.escape(text)
	end

	if p ~= nil then
		return `{RichText.openTag(p)}{v}</stroke>`
	end

	return v
end

local function markup(data, data2)
	local v

	if data2.strokeStyle == nil then
		v = strokeTag(data.strokeStyle, data.strokeThickness)
	end

	local v2 = content(data.Text or "", data.EngineTags, v)

	local v3 = getFontFace(data.fontStyle) or font
	local v4 = getFontFace(data2.fontStyle) or font

	if v3.Style == Enum.FontStyle.Italic and v4.Style ~= Enum.FontStyle.Italic then
		v2 = `<i>{v2}</i>`
	end

	local attributes = {}

	if v3.Family ~= v4.Family then
		attributes.family = v3.Family
	end

	if v3.Weight ~= v4.Weight then
		attributes.weight = tostring(v3.Weight.Value)
	end

	if fontSizeOf(data) ~= fontSizeOf(data2) then -- inferred equivalent call
		attributes.size = tostring(fontSizeOf(data)) -- inferred equivalent call
	end

	local textStyle = data.textStyle or {}
	local textStyle2 = data2.textStyle or {}

	if textStyle.Color3 ~= nil and textStyle.Color3 ~= textStyle2.Color3 then
		attributes.color = colorHex(textStyle.Color3) -- inferred equivalent call
	end

	local transparency = textStyle.Transparency or 0

	if transparency ~= (textStyle2.Transparency or 0) then
		attributes.transparency = tostring(transparency)
	end

	if next(attributes) ~= nil then
		return `{RichText.openTag({ name = "font", attributes = attributes })}{v2}</font>`
	end

	return v2
end

local function isItalic(p): boolean -- 1 equivalent call inferred from this helper
	return (getFontFace(p.fontStyle) or font).Style == Enum.FontStyle.Italic
end

local function hasColor(item): boolean -- 1 equivalent call inferred from this helper
	return item.textStyle ~= nil and item.textStyle.Color3 ~= nil
end

local function firstWhere(list, callback)
	for _, item in list do
		if callback(item) then
			return item
		end
	end

	return list[1]
end

local function base(list)
	local v = { fontStyle = 0, textStyle = 0, strokeStyle = 0, strokeThickness = 0 }
	local v2 = nil
	local flag = true

	for _, item in list do
		if not isItalic(item) then -- inferred equivalent call
			v2 = item
			flag = false
			break
		end
	end

	if flag then
		v2 = list[1]
	end

	v.fontStyle = v2.fontStyle
	local v3 = nil
	local flag2 = true

	for _, item in list do
		if not hasColor(item) then -- inferred equivalent call
			v3 = item
			flag2 = false
			break
		end
	end

	if flag2 then
		v3 = list[1]
	end

	v.textStyle = v3.textStyle

	v.strokeStyle = list[1].strokeStyle
	v.strokeThickness = list[1].strokeThickness
	return v
end

local TextBase = {}

function TextBase.createMerge(label)
	return {
		canMerge = function(): boolean
			return true
		end,
		labelKey = lineHeightOf,
		markup = markup,
		base = base,
		sharedOnly = { "strokeStyle", "strokeThickness" },
		label = label
	}
end

TextBase.measure = measure

function TextBase.measureFoundationText(p, p2)
	return withFoundationPadding(measure(p, p2), p.fontStyle, p2) -- inferred equivalent call
end

TextBase.withFoundationPadding = withFoundationPadding

function TextBase.split(p, p2: number, flag: boolean, p3)
	local v

	if flag then
		v = SplitText.SplitBy.Symbol
	else
		v = p.SplitBy or SplitText.SplitBy.Word
	end

	local parts, text = SplitText.split(v, function(p4)
		return measureString(p, p4, p3).X
	end, p.Text or "", p2)

	if text == nil then
		return p, nil
	end

	return withText(p, parts), withText(p, text) -- inferred equivalent call
end

function TextBase.trimStart(p)
	local text = p.Text or ""
	local text2 = string.gsub(text, "^%s+", "")

	if text2 == "" then
		return nil
	end

	if text2 == text then
		return p
	end

	return withText(p, text2) -- inferred equivalent call
end

function TextBase.trimEnd(p)
	local text = p.Text or ""
	local text2 = string.gsub(text, "%s+$", "")

	if text2 == text then
		return p
	end

	return withText(p, text2) -- inferred equivalent call
end

function TextBase.styleProps(p, p2)
	local fontStyle = p.fontStyle
	local v = withDefaultColor(p.textStyle, p2) -- inferred equivalent call
	return {
		TextColor3 = v:map(function(p3)
			return p3.Color3
		end),
		TextTransparency = v:map(function(p3)
			return p3.Transparency
		end),
		FontFace = fontStyle:map(function(p3)
			return getFontFace(p3) or font
		end),
		TextSize = fontStyle:map(function(p3)
			return if p3 and p3.FontSize then p3.FontSize else 16
		end),
		LineHeight = fontStyle:map(function(p3)
			return if p3 and p3.LineHeight then p3.LineHeight else 1
		end),
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center
	}
end

function TextBase.foundationProps(p, p2)
	local fontStyle = p.fontStyle
	return {
		fontStyle = {
			Font = fontStyle:map(function(p3)
				return getFontFace(p3) or font
			end),
			FontSize = fontStyle:map(function(p3)
				return if p3 and p3.FontSize then p3.FontSize else 16
			end)
		},
		textStyle = withDefaultColor(p.textStyle, p2), -- inferred equivalent call
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center
	}
end

function TextBase.useLineHeight(object)
	local ref = React.useRef(nil)
	React.useLayoutEffect(function()
		local function apply(p) -- 1 equivalent call inferred from this helper
			local current = ref.current

			if current ~= nil then
				current.LineHeight = not (p and p.LineHeight) and 1 or p.LineHeight
			end
		end
		apply(object:getValue()) -- inferred equivalent call
		return React.__subscribeToBinding(object, apply)
	end, { object })
	return ref
end

return TextBase
