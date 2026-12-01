local GameInvite = script:FindFirstAncestor("GameInvite")
local Context = GameInvite.Context
local parent = GameInvite.Parent

local React = require(parent.React)
local UIBlox = require(parent.UIBlox)
local SharedFlags = require(parent.SharedFlags)
local FFlagGameInviteModalUnlockMouse = SharedFlags.FFlagGameInviteModalUnlockMouse
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu

local GameInviteModalLayoutContext = require(Context.GameInviteModalLayoutContext)
local GameInviteModalManager = require(GameInvite.GameInviteModalManager)
local useInviteFriendsAreaBesideSideSheet = require(GameInvite.utils.useInviteFriendsAreaBesideSideSheet)

local useStyle = UIBlox.Core.Style.useStyle
local ImageSet = UIBlox.Core.ImageSet
local Images = UIBlox.App.ImageSet.Images

local rect = Rect.new(8, 8, 9, 9)

return function(p)
	local v = useStyle()
	local theme = v.Theme

	local v2 = React.useContext(GameInviteModalLayoutContext)
	local isFullWidth = v2.isFullWidth
	local isFullHeight = v2.isFullHeight
	local modalSize = v2.modalSize
	local v3

	if FFlagKeepSideSheetOpenBesideMenu then
		v3 = useInviteFriendsAreaBesideSideSheet()
	end

	if v3 and not p.isSpatialPanel then
		return React.createElement(ImageSet.ImageSetButton, {
			Name = "GameInviteBesideSideSheet",
			Selectable = false,
			Size = UDim2.fromOffset(v3.size.X, v3.size.Y),
			Position = UDim2.fromOffset(v3.position.X, v3.position.Y),
			AnchorPoint = Vector2.zero,
			BackgroundTransparency = 1,
			AutoButtonColor = false,
			Active = false,
			Modal = false,
			ZIndex = 0
		}, {
			GameInviteModalContainer = React.createElement(ImageSet.ImageSetButton, {
				Position = UDim2.fromScale(0, 0),
				Size = UDim2.fromScale(1, 1),
				AnchorPoint = Vector2.zero,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Image = Images["component_assets/circle_17"],
				ImageColor3 = theme.BackgroundDefault.Color,
				ImageTransparency = theme.BackgroundDefault.Transparency,
				ScaleType = Enum.ScaleType.Slice,
				SliceCenter = rect,
				AutoButtonColor = false,
				ClipsDescendants = true,
				Selectable = false
			}, p.children)
		})
	end

	local vector2, udim, v4

	if isFullWidth or isFullHeight then
		vector2 = Vector2.new(0.5, 1)

		udim = UDim2.new(0.5, 0, 1, 0)
		v4 = "component_assets/bullet_17"
	else
		vector2 = Vector2.new(0.5, 0.5)

		udim = UDim2.new(0.5, 0, 0.5, 0)
		v4 = "component_assets/circle_17"
	end

	return React.createElement(ImageSet.ImageSetButton, {
		Selectable = false,
		Size = UDim2.new(1, 0, 1, 0),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = v.Theme.Overlay.Color,
		Transparency = v.Theme.Overlay.Transparency,
		AutoButtonColor = false,
		Modal = FFlagGameInviteModalUnlockMouse and true or nil,
		ZIndex = 0,
		[React.Event.Activated] = function()
			GameInviteModalManager:closeModal()
		end
	}, {
		GameInviteModalContainer = React.createElement(ImageSet.ImageSetButton, {
			Position = udim,
			Size = modalSize,
			AnchorPoint = vector2,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Image = Images[v4],
			ImageColor3 = theme.BackgroundDefault.Color,
			ImageTransparency = theme.BackgroundDefault.Transparency,
			ScaleType = Enum.ScaleType.Slice,
			SliceCenter = rect,
			AutoButtonColor = false,
			ClipsDescendants = true,
			Selectable = false
		}, p.children)
	})
end
