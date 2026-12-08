local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local ShouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)

local Components = script.Parent.Parent.Parent.Components
local CellLabel = require(Components.CellLabel)

local Constants = require(script.Parent.Parent.Parent.Constants)

local CollapsibleSection = require(script.Parent.CollapsibleSection)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleConstants = require(script.Parent.VoiceDebugRoleConstants)
local VoiceDebugRoleHeaderCell = require(script.Parent.VoiceDebugRoleHeaderCell)

local Text = VoiceDebugRoleConstants.Text

local udim = UDim.new(VoiceDebugRoleConstants.SUBSCRIPTION_COL_SCALE, 0)
local SSRC_COLUMN_INDEX = VoiceDebugRoleConstants.SSRC_COLUMN_INDEX

local v = {
	{ key = "culled", header = Text.CulledHeader },
	{ key = "isMuted", header = Text.MutedHeader },
	{ key = "isMutedLocally", header = Text.MutedLocallyHeader }
}

local function columnPos(p: number) -- 3 equivalent calls inferred from this helper
	return UDim2.new(UDim.new(VoiceDebugRoleConstants.SUBSCRIPTION_COL_SCALE * p, 0), UDim.new(0, 0))
end

local function formatHexSsrc(audioSsrc: number?) -- 1 equivalent call inferred from this helper
	if type(audioSsrc) == "number" and audioSsrc == audioSsrc and audioSsrc % 1 == 0 then
		return string.format(Text.SsrcFormat, audioSsrc)
	end

	return Text.Unknown
end

local function formatYesNo(flag: boolean?) -- 1 equivalent call inferred from this helper
	if type(flag) ~= "boolean" then
		return Text.Unknown
	end

	return if flag then Text.Yes else Text.No
end

local function Badge(props)
	return Roact.createElement("Frame", {
		Size = props.size,
		Position = props.pos,
		BackgroundTransparency = 1
	}, {
		Pill = Roact.createElement("TextLabel", {
			AnchorPoint = Vector2.new(0, VoiceDebugRoleConstants.CENTER_Y_SCALE),
			Position = UDim2.new(0, 0, VoiceDebugRoleConstants.CENTER_Y_SCALE, 0),
			Size = UDim2.new(0, 0, 0, VoiceDebugRoleConstants.BADGE_HEIGHT),
			AutomaticSize = Enum.AutomaticSize.X,
			Text = props.text,
			Font = Constants.Font.MainWindow,
			TextSize = Constants.DefaultFontSize.MainWindow + VoiceDebugRoleConstants.BADGE_TEXT_SIZE_DELTA,
			TextColor3 = VoiceDebugRoleConstants.BADGE_TEXT_COLOR,
			BackgroundColor3 = VoiceDebugRoleConstants.BADGE_BACKGROUND_COLOR,
			BorderSizePixel = 0
		}, {
			Corner = Roact.createElement("UICorner", {
				CornerRadius = UDim.new(0, VoiceDebugRoleConstants.BADGE_CORNER_RADIUS)
			}),
			Padding = Roact.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, VoiceDebugRoleConstants.BADGE_PADDING_X),
				PaddingRight = UDim.new(0, VoiceDebugRoleConstants.BADGE_PADDING_X)
			})
		})
	})
end

local function FlagCell(props)
	local v2 = props.subscription[props.field]
	local udim2 = UDim2.new(udim, UDim.new(1, 0))
	local pos = columnPos(props.index) -- inferred equivalent call

	if props.viewerRole == VoiceDebugViewerRole.Player then
		if v2 == true then
			return Roact.createElement(Badge, {
				text = VoiceDebugRoleConstants.PlayerSubscriptionBadges[props.field],
				size = udim2,
				pos = pos
			})
		end

		return nil
	end

	return Roact.createElement(CellLabel, { text = formatYesNo(v2), size = udim2, pos = pos }) -- inferred equivalent call
end

local function HeaderCell(p)
	return Roact.createElement(VoiceDebugRoleHeaderCell, {
		text = p.text,
		size = UDim2.new(udim, UDim.new(1, 0)),
		pos = columnPos(p.index) -- inferred equivalent call
	})
end

local function VoiceDebugRoleSubscriptions(props)
	if not ShouldShowVoiceDebugRoleViews() then
		return nil
	end

	local subscriptions = props.subscriptions or {}
	local viewerRole = props.viewerRole

	local children = {
		AudioSsrc = Roact.createElement(HeaderCell, {
			text = Text.AudioSsrcHeader,
			index = SSRC_COLUMN_INDEX
		})
	}

	for k, v2 in v do
		children[v2.key] = Roact.createElement(HeaderCell, { text = v2.header, index = k })
	end

	local children2 = {}

	for k, subscription in subscriptions do
		local children3 = {
			AudioSsrc = Roact.createElement(CellLabel, {
				text = formatHexSsrc(subscription.audioSsrc), -- inferred equivalent call
				size = UDim2.new(udim, UDim.new(1, 0)),
				pos = columnPos(SSRC_COLUMN_INDEX) -- inferred equivalent call
			})
		}

		for k2, v2 in v do
			children3[v2.key] = Roact.createElement(FlagCell, {
				subscription = subscription,
				field = v2.key,
				index = k2,
				viewerRole = viewerRole
			})
		end

		children2["subscription" .. k] = Roact.createElement("Frame", {
			Size = UDim2.new(1, 0, 0, VoiceDebugRoleConstants.ROW_HEIGHT),
			LayoutOrder = k,
			BackgroundColor3 = Constants.Color.TextBoxGray,
			BackgroundTransparency = subscription.culled ~= true and 1 or VoiceDebugRoleConstants.CULLED_ROW_TRANSPARENCY,
			BorderSizePixel = 0
		}, children3)
	end

	if next(children2) == nil then
		children2.placeholder = Roact.createElement(CellLabel, {
			text = Text.Unknown,
			layoutOrder = 1,
			size = UDim2.new(1, 0, 0, VoiceDebugRoleConstants.ROW_HEIGHT),
			pos = UDim2.new()
		})
	end

	return Roact.createElement(
		CollapsibleSection,
		{ title = Text.SubscriptionsTitle, layoutOrder = props.layoutOrder },
		{
			Table = Roact.createElement(
				"Frame",
				{
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					BackgroundTransparency = 1,
					LayoutOrder = 1
				},
				{
					UIListLayout = Roact.createElement("UIListLayout", {
						SortOrder = Enum.SortOrder.LayoutOrder
					}),
					Header = Roact.createElement(
						"Frame",
						{
							Size = UDim2.new(1, 0, 0, VoiceDebugRoleConstants.ROW_HEIGHT),
							LayoutOrder = 1,
							BackgroundTransparency = 1
						},
						children
					),
					Rows = Roact.createElement(
						"Frame",
						{
							Size = UDim2.new(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
							LayoutOrder = 2,
							BackgroundTransparency = 1
						},
						{
							UIListLayout = Roact.createElement("UIListLayout", {
								SortOrder = Enum.SortOrder.LayoutOrder
							}),
							Rows = Roact.createFragment(children2)
						}
					)
				}
			)
		}
	)
end

return VoiceDebugRoleSubscriptions
