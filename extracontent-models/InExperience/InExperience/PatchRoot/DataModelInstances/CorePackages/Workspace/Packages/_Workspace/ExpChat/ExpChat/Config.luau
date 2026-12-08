local GuiService = game:GetService("GuiService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local parent = ExpChat.Parent
local AppCommonLib = require(parent.AppCommonLib)
local isTenFootInterface = AppCommonLib.isTenFootInterface
local ExpChatShared = require(parent.ExpChatShared)
local config = ExpChatShared.Config
local FFlagExpChatWindowLayoutRules = require(ExpChat.Flags.FFlagExpChatWindowLayoutRules)

local v = {
	ChatInputBarFont = Enum.Font.BuilderSansMedium,
	ChatInputBarFontFace = Font.new(
		"rbxasset://fonts/families/BuilderSans.json",
		Enum.FontWeight.Medium,
		Enum.FontStyle.Normal
	),
	ChatInputBarTextColor3 = Color3.fromRGB(255, 255, 255),
	ChatInputBarTextSize = 14,
	ChatInputBarSpatialPanelTextSize = 18,
	ChatInputBarTextStrokeColor = Color3.fromRGB(0, 0, 0),
	ChatInputBarTextStrokeTransparency = 0.5,
	ChatInputBarPlaceholderColor = Color3.fromRGB(178, 178, 178),
	ChatInputBarBackgroundColor = Color3.fromRGB(25, 27, 29),
	ChatInputBarBackgroundTransparency = 0.2,
	ChatInputBarBorderColor3 = Color3.fromRGB(255, 255, 255),
	ChatInputBarBorderTransparency = 0.8,
	ChatInputBarDefaultFocusKeyCode = Enum.KeyCode.Slash,
	ChatLayoutPosition = UDim2.new(0, 8, 0, 4),
	ChatLayoutAnchorPoint = Vector2.new(0, 0),
	ChatWindowSize = UDim2.fromScale(0.4, 0.25),
	ChatWindowFont = Font.new(
		"rbxasset://fonts/families/BuilderSans.json",
		Enum.FontWeight.Medium,
		Enum.FontStyle.Normal
	),
	ChatWindowTextColor3 = Color3.fromRGB(255, 255, 255),
	ChatWindowTextSize = 18,
	ChatWindowTextStrokeColor = Color3.fromRGB(0, 0, 0),
	ChatWindowSpatialPanelTextSize = 18,
	ChatWindowTextStrokeTransparency = 0.5,
	ChatWindowBackgroundColor3 = Color3.fromRGB(25, 27, 29),
	ChatWindowBackgroundTransparency = 0.3,
	ChatWindowBackgroundFadeOutTime = 3.5,
	ChatWindowTextFadeOutTime = 30,
	ChatWindowMessageHideRootFadeThreshold = config.ChatWindowMessageHideRootFadeThreshold,
	ChatWindowMaxWidth = 475,
	ChatWindowMaxHeight = 275,
	ChatWindowScrollBarThickness = 8,
	ChannelTabsSettings = {
		HorizontalBarHeight = 40,
		BackgroundTransparency = 0,
		BackgroundColor3 = Color3.fromRGB(25, 27, 29),
		HoverBackgroundColor3 = Color3.fromRGB(125, 125, 125),
		FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal),
		TextSize = 14,
		TextColor3 = Color3.fromRGB(175, 175, 175),
		SelectedTabTextColor3 = Color3.fromRGB(255, 255, 255),
		TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
		TextStrokeTransparency = 1,
		UnreadDotColor3 = Color3.fromRGB(255, 255, 255),
		DividerSize = 1,
		DividerColor3 = Color3.fromRGB(255, 255, 255),
		DividerTransparency = 0.7,
		BorderColor3 = Color3.fromRGB(100, 100, 100),
		BorderTransparency = 0,
		MinTabWidth = 72,
		DropdownIconContainerWidth = 55,
		DropdownIconPadding = 15
	},
	DefaultChannelNames = config.DefaultChannelNames,
	MessageCharacterLimit = 200,
	VERIFIED_EMOJI = utf8.char(57344),
	LOCK_EMOJI = utf8.char(128274),
	DOT_TEXT = utf8.char(8226),
	INTERPUNCT_TEXT = "●",
	TopBarVerticalOffset = GuiService:GetGuiInset().Y,
	DefaultBubbleChatChildrenCustomizationProperties = {
		ImageLabel = {
			Image = "",
			ImageColor3 = Color3.new(1, 1, 1),
			ImageRectOffset = Vector2.new(),
			ImageRectSize = Vector2.new(),
			ScaleType = Enum.ScaleType.Stretch,
			SliceCenter = Rect.new(Vector2.new(), Vector2.new()),
			SliceScale = 1,
			TileSize = UDim2.fromScale(1, 1)
		},
		UIGradient = {
			Enabled = false,
			Color = ColorSequence.new(Color3.fromRGB(150, 150, 150), Color3.fromRGB(250, 250, 250)),
			Offset = Vector2.new(),
			Rotation = 0,
			Transparency = NumberSequence.new(0)
		},
		UICorner = { CornerRadius = UDim.new(0, 12) },
		UIPadding = {
			PaddingTop = UDim.new(0, 8),
			PaddingRight = UDim.new(0, 8),
			PaddingBottom = UDim.new(0, 8),
			PaddingLeft = UDim.new(0, 8)
		}
	},
	DefaultBubbleChatMessagePropertiesInstanceSettings = {
		BackgroundColor3 = Color3.fromRGB(250, 250, 250),
		BackgroundTransparency = 0.1,
		FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal),
		TextColor3 = Color3.fromRGB(57, 59, 61),
		TextSize = 16
	},
	DefaultChatWindowMessagePropertiesInstanceSettings = {
		FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal),
		TextSize = 18,
		TextColor3 = Color3.fromRGB(255, 255, 255),
		TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
		TextStrokeTransparency = 0.5
	},
	DefaultChatWindowChildrenCustomizationProperties = {
		UIGradient = {
			Enabled = false,
			Color = ColorSequence.new(Color3.fromRGB(150, 150, 150), Color3.fromRGB(250, 250, 250)),
			Offset = Vector2.new(),
			Rotation = 0,
			Transparency = NumberSequence.new(0)
		}
	},
	AutocompleteEntryDefaultSizeY = 30,
	AutocompleteFrameDefaultSizeY = 105,
	AutocompleteSelectedColor = Color3.fromRGB(255, 255, 255),
	AutocompleteSelectedTransparency = 0.85,
	ChatInputBarDefaultAutocompleteEnabled = false,
	AvatarChatUISettings = {
		FrameHeight = 30,
		IconSize = UDim2.fromOffset(24, 24),
		IconTransparency = 0.1,
		DoubleIconButtonSize = UDim2.fromOffset(38, 30),
		SingleIconButtonSize = UDim2.fromOffset(30, 30),
		SingleIconCornerRadiusOffset = 8,
		DoubleIconCornerRadiusOffset = 10,
		DividerSize = UDim2.fromOffset(2, 18),
		DividerColor = Color3.fromHex("#BDBEBE")
	},
	Permissions = { CAMERA_ACCESS = "camera", MICROPHONE_ACCESS = "microphone" },
	EnableChatButtonBackgroundTransparency = 0,
	EnableChatButtonBackgroundColor = Color3.fromRGB(51, 95, 255),
	EnableChatButtonFontFace = Font.new(
		"rbxasset://fonts/families/BuilderSans.json",
		Enum.FontWeight.SemiBold,
		Enum.FontStyle.Normal
	),
	PresetTray = {
		DesktopHeight = 200,
		MobileHeight = 216,
		MinHeight = 100,
		MaxHeight = 216,
		ChatWindowPadding = 8,
		CompactWidthThreshold = 720,
		ButtonHeight = 32,
		TabHeight = 32,
		HandleWidth = 40,
		SlideSpring = { dampingRatio = 1, frequency = 3.5 },
		FlyOutWidth = 360,
		FlyOutHeight = 240
	},
	PresetChat = {
		Icon = "lightning-bolt",
		EmojiIcon = "circle-face-emoji",
		IconVariant = "Regular",
		IconVariantActive = "Filled",
		ButtonWidth = 32
	}
}

if isTenFootInterface() then
	v.ChatWindowSize = UDim2.fromScale(0.4, 0.4)
	v.ChatWindowMaxWidth = 768
	v.ChatWindowMaxHeight = 432
end

if not FFlagExpChatWindowLayoutRules then
	return v
end

local clone = table.clone(v)
function clone.resetToDefaults()
	for k, v2 in v do
		clone[k] = v2
	end
end
return clone
