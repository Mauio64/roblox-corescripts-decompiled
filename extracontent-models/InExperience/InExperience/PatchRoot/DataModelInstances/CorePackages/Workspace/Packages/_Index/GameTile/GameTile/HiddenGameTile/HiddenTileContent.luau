local GuiService = game:GetService("GuiService")

local GameTile = script:FindFirstAncestor("GameTile")
local parent = GameTile.Parent

local Display = require(parent.Display)
local Foundation = require(parent.Foundation)
local Localization = require(parent.Localization)
local React = require(parent.React)
local ReactFocusNavigation = require(parent.ReactFocusNavigation)
local Responsive = require(parent.Responsive)
local RoactServiceTags = require(parent.RoactServiceTags)
local RoactUtils = require(parent.RoactUtils)
local RobloxAppHooks = require(parent.RobloxAppHooks)
local SharedFlags = require(parent.SharedFlags)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)

local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local useLocalization = Localization.Hooks.useLocalization
local useFocusGuiObject = ReactFocusNavigation.useFocusGuiObject
local RoactNetworking = RoactServiceTags.RoactNetworking
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useRoactService = RobloxAppHooks.useRoactService

local getGameTileHiddenStore = require(GameTile.HiddenGameTile.getGameTileHiddenStore)
local undoGameNotInterested = require(GameTile.undoGameNotInterested)

local FFlagLuaAppNotInterestedTileFeedbackButton = SharedFlags.FFlagLuaAppNotInterestedTileFeedbackButton
local FFlagLuaAppNotInterestedMobileSnackbar = SharedFlags.FFlagLuaAppNotInterestedMobileSnackbar

local function HiddenTileContent(props)
	local dispatch = useDispatch()
	local ref = React.useRef(nil)
	local v = useTokens()
	local v2 = useFocusGuiObject()
	local networking = useRoactService(RoactNetworking)
	local v3

	if FFlagLuaAppNotInterestedMobileSnackbar then
		local v4 = React.useMemo(function()
			return Signals.createComputed(function(p)
				local viewportSize = Display.GetDisplayStore(p).getViewportSize(p)
				local preferredInputType = Responsive.GetInputModeStore(p).getPreferredInputType(p)
				return Responsive.getIsCompactTouch(viewportSize, preferredInputType)
			end)
		end, {})

		v3 = SignalsReact.useSignalState(v4)
	end

	local v4 = useLocalization({
		undoLabel = "Feature.GameDetails.Action.Undo",
		hiddenTileMessage = "Feature.GameDetails.Message.SuggestLessOften",
		giveFeedbackLabel = FFlagLuaAppNotInterestedTileFeedbackButton and "Feature.GameDetails.Action.GiveFeedback" or nil
	})
	local v5, onActivated

	if FFlagLuaAppNotInterestedTileFeedbackButton then
		local v6 = React.useMemo(function()
			local getFeedbackOpeners = getGameTileHiddenStore(props.collectionId or "").getFeedbackOpeners
			return Signals.createComputed(function(p): boolean
				return getFeedbackOpeners(p)[props.universeId] ~= nil
			end)
		end, { props.collectionId, props.universeId })
		v5 = SignalsReact.useSignalState(v6)

		onActivated = React.useCallback(function()
			local v7 = getGameTileHiddenStore(props.collectionId or "").getFeedbackOpeners(false)[props.universeId]

			if v7 then
				v7()
			end
		end, { props.collectionId, props.universeId })
	end

	local onActivated2 = React.useCallback(function()
		local function onOptimisticUnhide()
			if GuiService.SelectedCoreObject == ref.current then
				task.delay(0, function()
					if props.parentRef then
						v2(props.parentRef.current)
					end
				end)
			end
		end

		undoGameNotInterested({
			appPage = props.appPage,
			collectionId = props.collectionId,
			dispatch = dispatch,
			isSponsored = props.isSponsored,
			networking = networking,
			onOptimisticUnhide = onOptimisticUnhide,
			setGameHidden = props.setGameHidden,
			universeId = props.universeId
		})
	end, {
		networking,
		v2,
		props.setGameHidden,
		props.universeId,
		props.collectionId,
		props.appPage,
		props.parentRef,
		dispatch,
		props.isSponsored
	})

	local createElement = React.createElement
	local message

	if not (FFlagLuaAppNotInterestedMobileSnackbar and v3) then
		message = React.createElement(Text, {
			AutomaticSize = Enum.AutomaticSize.Y,
			fontStyle = v.Typography.BodySmall,
			LayoutOrder = 1,
			Size = UDim2.fromScale(1, 0),
			Text = v4.hiddenTileMessage,
			textStyle = v.Color.Content.Default,
			TextWrapped = true
		})
	end

	local v6 = {
		Message = message,
		UndoButton = React.createElement(Button, {
			LayoutOrder = 2,
			onActivated = onActivated2,
			size = InputSize.XSmall,
			text = v4.undoLabel,
			variant = ButtonVariant.Standard,
			ref = ref,
			testId = `--game-tile-hidden-undo-{props.universeId}`
		}),
		GiveFeedbackButton = 0
	}
	local giveFeedbackButton

	if FFlagLuaAppNotInterestedTileFeedbackButton and v5 then
		giveFeedbackButton = React.createElement(Button, {
			LayoutOrder = 3,
			onActivated = onActivated,
			size = InputSize.XSmall,
			text = v4.giveFeedbackLabel,
			variant = ButtonVariant.Standard,
			testId = `--game-tile-hidden-give-feedback-{props.universeId}`
		})
	end

	v6.GiveFeedbackButton = giveFeedbackButton
	return createElement(
		View,
		{
			tag = "size-full gap-small col align-x-center align-y-center bg-surface-100 radius-medium padding-medium"
		},
		v6
	)
end

return React.memo(HiddenTileContent)
