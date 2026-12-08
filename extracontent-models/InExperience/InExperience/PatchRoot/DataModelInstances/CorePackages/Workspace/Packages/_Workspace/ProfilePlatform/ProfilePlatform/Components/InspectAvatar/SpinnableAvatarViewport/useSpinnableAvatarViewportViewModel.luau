local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local parent = ProfilePlatform.Parent

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local React = require(parent.React)
local Foundation = require(parent.Foundation)
require(parent.EditProfileBackground)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization

require(ProfilePlatform.Common.Types)
local InspectAvatarUtils = require(script.Parent.Parent.InspectAvatarUtils)
local ItemDisplayHelpers = require(script.Parent.Parent.ItemDisplayHelpers)
local AvatarSpin = script.Parent.Parent.AvatarSpin
local AvatarSpinPhysics = require(AvatarSpin.AvatarSpinPhysics)
local CalloutItemInfo = require(AvatarSpin.CalloutItemInfo)
require(AvatarSpin.CalloutLayout)
local CalloutScoring = require(AvatarSpin.CalloutScoring)
local ItemAnchors = require(AvatarSpin.ItemAnchors)
local AnchorSurfaceSnap = require(AvatarSpin.AnchorSurfaceSnap)
local GetInspectAvatarSpinIntroStore = require(ProfilePlatform.Stores.GetInspectAvatarSpinIntroStore)
local TapTargets = require(AvatarSpin.TapTargets)
require(script.Parent.SpinnableAvatarViewportView)
local useSpinDragInput = require(script.Parent.useSpinDragInput)
local useSpinRenderLoop = require(script.Parent.useSpinRenderLoop)

local useTokens = Foundation.Hooks.useTokens
local usePreferences = Foundation.Hooks.usePreferences
local isItemPurchasable = InspectAvatarUtils.isItemPurchasable
local getEffectivePrice = InspectAvatarUtils.getEffectivePrice
local getStatusKind = CalloutItemInfo.getStatusKind
local getCurrentPriceLine = CalloutItemInfo.getCurrentPriceLine

local function yawFacingCamera(normal: Vector3) -- 1 equivalent call inferred from this helper
	return (math.deg((math.atan2(normal.X, -normal.Z))))
end

local v = {}

for k, v2 in ItemDisplayHelpers.PRICE_STATUS_LOCALIZATION_KEYS do
	v[k] = v2
end

local function useSpinnableAvatarViewportViewModel(data)
	local serviceOverrides = data.serviceOverrides
	local runService

	if serviceOverrides and serviceOverrides.runService then
		runService = serviceOverrides.runService
	else
		runService = RunService
	end

	local userInputService

	if serviceOverrides and serviceOverrides.userInputService then
		userInputService = serviceOverrides.userInputService
	else
		userInputService = UserInputService
	end

	local clock

	if serviceOverrides and serviceOverrides.clock then
		clock = serviceOverrides.clock
	else
		clock = os.clock
	end

	local playSnapHaptic

	if serviceOverrides then
		playSnapHaptic = serviceOverrides.playSnapHaptic
	end

	local reducedMotion = usePreferences().reducedMotion == true
	local ref = React.useRef(reducedMotion)
	ref.current = reducedMotion

	local v2 = useTokens()
	local v3 = useLocalization({
		buy = "Feature.Catalog.Action.Buy",
		rotate = "Feature.Avatar.Action.Rotate"
	})

	local v4 = useLocalization(v)

	local state, setState = React.useState(nil)
	local state2, setState2 = React.useState(false)
	local ref2 = React.useRef(false)
	local ref3 = React.useRef(nil)
	local ref4 = React.useRef(CFrame.new())
	local ref5 = React.useRef(nil)
	local state3, setState3 = React.useState(nil)
	local ref6 = React.useRef(nil)
	ref6.current = state3

	local v5 = React.useMemo(function()
		local displayItemsById = {}

		for _, displayItem in data.displayItems do
			if displayItem.id then
				displayItemsById[displayItem.id] = displayItem
			end
		end

		return displayItemsById
	end, { data.displayItems })

	local v6 = React.useMemo(function()
		local result = {}

		for k, displayItem in data.displayItems do
			if displayItem.id then
				result[displayItem.id] = k
			end
		end

		return result
	end, { data.displayItems })
	local findAccessory

	if serviceOverrides then
		findAccessory = serviceOverrides.findAccessory
	else
		findAccessory = nil
	end

	local itemAnchors = React.useMemo(function()
		if not state then
			return {}
		end

		local resolved = ItemAnchors.resolve(state.character, data.displayItems, findAccessory)
		return AnchorSurfaceSnap.snap(
			state.worldModel,
			resolved,
			state.character:GetPivot(),
			state.camera.CFrame.Position
		)
	end, { state, data.displayItems, findAccessory })

	local rankingById = React.useMemo(function()
		local v7 = {}

		for k, v8 in v5 do
			v7[k] = getEffectivePrice(v8)
		end

		local priceRanks = CalloutScoring.priceRanks(v7)
		local result = {}

		for k, v8 in v5 do
			result[k] = { statusKind = getStatusKind(v8), priceRank = priceRanks[k] }
		end

		return result
	end, { v5 })

	local coverageById = React.useMemo(function()
		local result = {}

		for _, v7 in itemAnchors do
			result[v7.itemId] = CalloutScoring.viewCoverage(v7.anchors)
		end

		return result
	end, { itemAnchors })

	local pinItemIds = React.useMemo(function()
		local itemIds = {}

		for _, v7 in itemAnchors do
			table.insert(itemIds, v7.itemId)
		end

		return itemIds
	end, { itemAnchors })

	local isClosing = data.isClosing == true
	local ref7 = React.useRef(isClosing)
	ref7.current = isClosing

	local userId = data.userId
	local ref8 = React.useRef(userId)
	ref8.current = userId
	local ref9 = React.useRef(nil)

	local onSceneReady = React.useCallback(function(current)
		if ref8.current ~= userId or ref9.current == current then
			return
		end

		ref9.current = current
		ref4.current = current.character:GetPivot()
		local current2 = AvatarSpinPhysics.new()

		if not (ref.current or ref7.current or GetInspectAvatarSpinIntroStore(false).getHasPlayedIntro(false)) then
			GetInspectAvatarSpinIntroStore(false).markIntroPlayed()
			current2:tweenBy(360, 2.4)
		end

		ref3.current = current2
		setState(current)
	end, { userId })

	local scene = data.scene
	React.useEffect(function()
		if scene then
			onSceneReady(scene)
		end
	end, { scene, onSceneReady })

	React.useEffect(function()
		if not scene or state ~= scene then
			return nil
		end

		local character = scene.character
		local current = ref4.current
		return function()
			if character.Parent then
				character:PivotTo(current)
			end
		end
	end, { scene, state })

	React.useEffect(function()
		local current = ref3.current

		if isClosing and current then
			ref5.current = nil
			current:tweenBy(AvatarSpinPhysics.shortestDelta(current.angle, 0), 0.28)
		end
	end, { isClosing })

	local onCalloutsShown = data.onCalloutsShown
	local v7 = useSpinRenderLoop({
		scene = state,
		physicsRef = ref3,
		baseCFrameRef = ref4,
		dragRef = ref5,
		wasThrownRef = ref2,
		isClosingRef = ref7,
		focusedId = state3,
		focusedIdRef = ref6,
		itemAnchors = itemAnchors,
		rankingById = rankingById,
		coverageById = coverageById,
		runService = runService,
		snapHapticOverride = playSnapHaptic,
		setShowHint = setState2,
		onCalloutsRevealed = React.useCallback(function(items)
			if not onCalloutsShown then
				return
			end

			local v7 = {}

			for _, item in items do
				local v8 = v5[item.id]

				if v8 then
					table.insert(v7, v8)
				end
			end

			onCalloutsShown(v7)
		end, { onCalloutsShown, v5 })
	})

	local placements = v7.placements
	local pinStates = v7.pinStates
	local revealedRef = v7.revealedRef
	local placementsRef = v7.placementsRef

	local openItemDetails = data.openItemDetails
	local onBuyItem = data.onBuyItem

	local v8 = React.useCallback(function(p: string, p2: string?)
		local v8 = v5[p]

		if not v8 then
			return
		end

		setState3(p)
		local itemType = v8.itemType or "Asset"

		if p2 then
			openItemDetails(p, itemType, v6[p], p2)
		else
			openItemDetails(p, itemType, v6[p])
		end
	end, { v5, v6, openItemDetails })

	local onPinActivated = React.useCallback(function(p: string)
		v8(p, "pin")
	end, { v8 })

	local v9 = useSpinDragInput({
		physicsRef = ref3,
		dragRef = ref5,
		wasThrownRef = ref2,
		isClosing = isClosing,
		userInputService = userInputService,
		clock = clock,
		setFocusedId = setState3,
		setShowHint = setState2,
		onTap = React.useCallback(function(p)
			local layer = p.layer

			if not (state and layer) then
				setState3(nil)
				return
			end

			local v9 = p.startPosition - layer.AbsolutePosition
			local v10 = not revealedRef.current and {} or placementsRef.current

			if TapTargets.isOverPinOrCard(v9, v10, pinStates:getValue()) then
				return
			end

			local tappedItem = TapTargets.findTappedItem(state, itemAnchors, v9, pinStates:getValue())

			if tappedItem and v5[tappedItem] then
				v8(tappedItem)
			else
				setState3(nil)
			end
		end, { state, itemAnchors, v5, v8, pinStates }),
		onSpinStarted = data.onSpinStarted
	})

	local focusItem = React.useCallback(function(p: string): boolean
		local current = ref3.current
		local v10 = nil

		for _, v11 in itemAnchors do
			if v11.itemId == p then
				v10 = v11
				break
			end
		end

		if not v10 or not current or ref6.current == p then
			return false
		end

		setState3(p)

		local angle = current.angle
		local v11 = nil

		for _, anchor in v10.anchors do
			if not (anchor.normal and anchor.weight >= 0.85) then
				continue
			end

			local v12 = AvatarSpinPhysics.shortestDelta(angle, yawFacingCamera(anchor.normal)) -- inferred equivalent call

			if not (v11 == nil or math.abs(v12) < math.abs(v11)) then
				continue
			end

			v11 = v12
		end

		if v11 and math.abs(v11) > AvatarSpinPhysics.SNAP_TOLERANCE_DEGREES then
			current:tweenBy(v11, ref.current and 0.001 or math.abs(v11) / 360 * 0.7 + 0.3)
		end

		return true
	end, { itemAnchors })

	local controllerRef = data.controllerRef
	React.useEffect(function()
		if not controllerRef then
			return nil
		end

		controllerRef.current = { focusItem = focusItem }
		return function()
			controllerRef.current = nil
		end
	end, { controllerRef, focusItem })

	local callouts = React.useMemo(function()
		local result = {}

		if isClosing then
			return result
		end

		for _, placement in placements do
			local v10 = v5[placement.id]

			if not v10 then
				continue
			end

			local id = placement.id
			local v11 = {
				id = id,
				name = v10.name or "",
				priceLineContent = getCurrentPriceLine(v10, v2, v4),
				buyText = 0,
				onBuy = 0,
				onActivated = 0,
				isFocused = 0,
				position = 0,
				size = 0,
				attachPoint = 0
			}
			local buyText

			if isItemPurchasable(v10) then
				buyText = v3.buy
			end

			v11.buyText = buyText
			function v11.onBuy()
				onBuyItem(id)
			end
			function v11.onActivated()
				v8(id, "callout")
			end
			v11.isFocused = id == state3
			v11.position = Vector2.new(placement.x, placement.y)
			v11.size = Vector2.new(placement.width, placement.height)
			v11.attachPoint = Vector2.new(placement.attachX, placement.attachY)
			table.insert(result, v11)
		end

		return result
	end, {
		placements,
		isClosing,
		state3,
		v5,
		v2,
		v4,
		v3,
		onBuyItem,
		v8
	})

	return {
		showScene = scene == nil,
		height = data.height,
		userId = data.userId,
		userThumbnail = data.userThumbnail,
		onSceneReady = onSceneReady,
		onInputBegan = v9.onInputBegan,
		pinItemIds = pinItemIds,
		pinStates = pinStates,
		pinColor = v2.Color.Extended.White.White_100.Color3,
		pinRingColor = v2.Color.OverMedia.OverMedia_0.Color3,
		focusColor = v2.Color.ActionEmphasis.Background.Color3,
		onPinActivated = onPinActivated,
		callouts = callouts,
		areCalloutsShown = v7.areCalloutsShown and not isClosing,
		reduceMotion = reducedMotion,
		showHint = state2 and not isClosing,
		hintText = v3.rotate
	}
end

return useSpinnableAvatarViewportViewModel
