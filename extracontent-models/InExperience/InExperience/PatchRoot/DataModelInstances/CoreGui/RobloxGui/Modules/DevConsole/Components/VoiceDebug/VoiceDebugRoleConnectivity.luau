local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local ShouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)

local Components = script.Parent.Parent.Parent.Components
local CellLabel = require(Components.CellLabel)

local Constants = require(script.Parent.Parent.Parent.Constants)

local CollapsibleSection = require(script.Parent.CollapsibleSection)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleDerived = require(script.Parent.VoiceDebugRoleDerived)
local VoiceDebugRoleHeaderCell = require(script.Parent.VoiceDebugRoleHeaderCell)
local VoiceDebugRoleConstants = require(script.Parent.VoiceDebugRoleConstants)

local ConnectionState = VoiceDebugRoleConstants.ConnectionState
local Text = VoiceDebugRoleConstants.Text

local udim = UDim.new(VoiceDebugRoleConstants.LABEL_COL_SCALE, 0)
local udim2 = UDim.new(VoiceDebugRoleConstants.LEG_COL_SCALE, 0)

local v = {
	[ConnectionState.Connected] = Constants.Color.HoverGreen,
	[ConnectionState.Connecting] = Constants.Color.WarningYellow,
	[ConnectionState.Reconnecting] = Constants.Color.WarningYellow,
	[ConnectionState.Disconnected] = Constants.Color.ErrorRed
}

local function orUnknown(p: string?) -- 3 equivalent calls inferred from this helper
	return if p == nil or p == "" then Text.Unknown else p
end

local function StatusCell(props)
	local v2 = VoiceDebugRoleConstants.STATUS_DOT_SIZE + VoiceDebugRoleConstants.STATUS_DOT_GAP

	return Roact.createElement("Frame", {
		Size = props.size,
		Position = props.pos,
		BackgroundTransparency = 1
	}, {
		Dot = Roact.createElement("Frame", {
			AnchorPoint = Vector2.new(0, VoiceDebugRoleConstants.CENTER_Y_SCALE),
			Position = UDim2.new(0, 0, VoiceDebugRoleConstants.CENTER_Y_SCALE, 0),
			Size = UDim2.new(0, VoiceDebugRoleConstants.STATUS_DOT_SIZE, 0, VoiceDebugRoleConstants.STATUS_DOT_SIZE),
			BackgroundColor3 = props.color or Constants.Color.UnselectedGray,
			BorderSizePixel = 0
		}, {
			Corner = Roact.createElement("UICorner", { CornerRadius = UDim.new(1, 0) })
		}),
		Value = Roact.createElement(CellLabel, {
			text = props.text,
			size = UDim2.new(1, -v2, 1, 0),
			pos = UDim2.new(0, v2, 0, 0)
		})
	})
end

local function LegRow(props)
	return Roact.createElement(
		"Frame",
		{
			Size = UDim2.new(1, 0, 0, VoiceDebugRoleConstants.ROW_HEIGHT),
			LayoutOrder = props.layoutOrder,
			BackgroundTransparency = 1
		},
		{
			Label = Roact.createElement(CellLabel, {
				text = props.label,
				size = UDim2.new(udim, UDim.new(1, 0)),
				pos = UDim2.new(0, 0, 0, 0),
				textTruncate = Enum.TextTruncate.AtEnd
			}),
			Publish = Roact.createElement(CellLabel, {
				text = orUnknown(props.publish), -- inferred equivalent call
				size = UDim2.new(udim2, UDim.new(1, 0)),
				pos = UDim2.new(udim, UDim.new(0, 0))
			}),
			Subscribe = Roact.createElement(CellLabel, {
				text = orUnknown(props.subscribe), -- inferred equivalent call
				size = UDim2.new(udim2, UDim.new(1, 0)),
				pos = UDim2.new(udim + udim2, UDim.new(0, 0))
			})
		}
	)
end

local function TransportTable(p)
	local connectivity = p.connectivity
	local rebootCount

	if connectivity.rebootCount ~= nil then
		rebootCount = tostring(connectivity.rebootCount)
	end

	local v2

	if connectivity.timeToConnectedMs and connectivity.timeToConnectedMs > 0 then
		v2 = string.format(Text.TimeToConnectedFormat, connectivity.timeToConnectedMs)
	end

	return Roact.createElement(
		"Frame",
		{
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			LayoutOrder = p.layoutOrder
		},
		{
			UIListLayout = Roact.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder
			}),
			Title = Roact.createElement(CellLabel, {
				text = Text.TransportTitle,
				bold = true,
				layoutOrder = 1,
				size = UDim2.new(1, 0, 0, VoiceDebugRoleConstants.ROW_HEIGHT),
				pos = UDim2.new()
			}),
			Header = Roact.createElement(
				"Frame",
				{
					Size = UDim2.new(1, 0, 0, VoiceDebugRoleConstants.ROW_HEIGHT),
					LayoutOrder = 2,
					BackgroundTransparency = 1
				},
				{
					Publish = Roact.createElement(VoiceDebugRoleHeaderCell, {
						text = Text.PublishHeader,
						size = UDim2.new(udim2, UDim.new(1, 0)),
						pos = UDim2.new(udim, UDim.new(0, 0))
					}),
					Subscribe = Roact.createElement(VoiceDebugRoleHeaderCell, {
						text = Text.SubscribeHeader,
						size = UDim2.new(udim2, UDim.new(1, 0)),
						pos = UDim2.new(udim + udim2, UDim.new(0, 0))
					})
				}
			),
			Restarts = Roact.createElement(LegRow, {
				label = Text.IceRestartsLabel,
				publish = rebootCount,
				subscribe = rebootCount,
				layoutOrder = 3
			}),
			TimeToConnected = Roact.createElement(LegRow, {
				label = Text.TimeToConnectedLabel,
				publish = v2,
				subscribe = v2,
				layoutOrder = 4
			}),
			ConnectionPath = Roact.createElement(LegRow, {
				label = Text.ConnectionPathLabel,
				publish = VoiceDebugRoleDerived.candidatePathFromPair(
					connectivity.selectedCandidatePairLocalTypePublish,
					connectivity.selectedCandidatePairRemoteTypePublish
				),
				subscribe = VoiceDebugRoleDerived.candidatePathFromPair(
					connectivity.selectedCandidatePairLocalTypeSubscribe,
					connectivity.selectedCandidatePairRemoteTypeSubscribe
				),
				layoutOrder = 5
			})
		}
	)
end

local function VoiceDebugRoleConnectivity(props)
	if not ShouldShowVoiceDebugRoleViews() then
		return nil
	end

	local connectivity = props.connectivity or {}
	local viewerRole = props.viewerRole

	local connectionStateFromIce = VoiceDebugRoleDerived.connectionStateFromIce(
		connectivity.iceConnectionStatePublish,
		connectivity.iceConnectionStateSubscribe
	)

	local createElement = Roact.createElement
	local v2 = { title = Text.ConnectivityTitle, layoutOrder = props.layoutOrder }
	local v3 = {
		VoiceConnection = Roact.createElement(
			"Frame",
			{
				Size = UDim2.new(1, 0, 0, VoiceDebugRoleConstants.ROW_HEIGHT),
				LayoutOrder = 1,
				BackgroundTransparency = 1
			},
			{
				Label = Roact.createElement(CellLabel, {
					text = Text.VoiceConnectionLabel,
					size = UDim2.new(udim, UDim.new(1, 0)),
					pos = UDim2.new(0, 0, 0, 0)
				}),
				State = Roact.createElement(StatusCell, {
					text = orUnknown(connectionStateFromIce), -- inferred equivalent call
					color = connectionStateFromIce and v[connectionStateFromIce],
					size = UDim2.new(UDim.new(1, 0) - udim, UDim.new(1, 0)),
					pos = UDim2.new(udim, UDim.new(0, 0))
				})
			}
		),
		Transport = 0
	}
	local transport

	if viewerRole == VoiceDebugViewerRole.Creator then
		transport = Roact.createElement(TransportTable, {
			connectivity = connectivity,
			layoutOrder = 2
		})
	end

	v3.Transport = transport
	return createElement(CollapsibleSection, v2, v3)
end

return VoiceDebugRoleConnectivity
