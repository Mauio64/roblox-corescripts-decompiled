local parent = script.Parent.Parent.Parent
local parent2 = parent.Parent

local MomentsCommon = require(parent2.MomentsCommon)
local React = require(parent2.React)
local RoactUtils = require(parent2.RoactUtils)
local Signals = require(parent2.Signals)
local SocialStopwatch = require(parent2.SocialStopwatch)
local UIBlox = require(parent2.UIBlox)

local GetMomentsCapabilities = MomentsCommon.Stores.GetMomentsCapabilities
local IconButton = UIBlox.App.Button.IconButton
local Images = UIBlox.App.ImageSet.Images
local useStyle = UIBlox.Core.Style.useStyle

local useAnalytics = require(parent.Analytics.useAnalytics)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useRef = React.useRef
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector

local canCreateMoments = require(parent.Utils.canCreateMoments)
local CapturesPolicy = require(parent.App.CapturesPolicy)
local CaptureType = require(parent.Enums.CaptureType)
local CheckMomentsEligibility = require(parent.Thunks.CheckMomentsEligibility)
local Constants = require(parent.Constants)
local DeleteWarningModalOpened = require(parent.Actions.DeleteWarningModalOpened)
local EventNames = require(parent.Analytics.EventNames)
local ExternalShareSourceType = require(parent.Enums.ExternalShareSourceType)
local getIsDeleteWarningModalOptedOut = require(parent.Utils.getIsDeleteWarningModalOptedOut)
local getCaptureObject = require(parent.Utils.getCaptureObject)
local getSaveToStoragePermission = require(parent.Utils.getSaveToStoragePermission)
local isEligibleForMoments = require(parent.Utils.isEligibleForMoments)
local ShareCapture = require(parent.Thunks.ShareCapture)
local StartMomentsCreationFlow = require(parent.Thunks.StartMomentsCreationFlow)
require(parent.Types)

local FFlagEnableCapturesGalleryRetrievalCoreScript = require(parent.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)
local FFlagCapturesCarouselMomentsButton = require(parent.Flags.FFlagCapturesCarouselMomentsButton)
local FFlagCreateMomentsToast = require(parent.Flags.FFlagCreateMomentsToast)

local FIntMomentsInExperienceMinCaptureSeconds = require(parent.Flags.FIntMomentsInExperienceMinCaptureSeconds)

local udim = UDim.new(0.12, 0)
local udim2 = UDim2.fromOffset(36, 36)
local udim3 = UDim.new(0, 8)

local CapturesCarousel = MomentsCommon.Analytics.FunnelEventNames.CreationIntentSource.CapturesCarousel

local v = { 0, -1, 1 }

local function canCreateMomentFromCapture(p): boolean -- 2 equivalent calls inferred from this helper
	if p == nil then
		return false
	end

	if p.CaptureType ~= Enum.CaptureType.Video then
		return true
	end

	local timeLength = p.TimeLength
	return type(timeLength) == "number" and FIntMomentsInExperienceMinCaptureSeconds <= timeLength
end

return (CapturesPolicy.connect(function(p)
	return { enableShareCaptureCTA = p.enableShareCaptureCTA() }
end)(function(props)
	local v2 = useAnalytics()
	local v3 = useDispatch()
	local v4 = useStyle()

	local v5 = useRef(0)

	local v6 = useSelector(function(p)
		local selectedCaptureIndex = p[Constants.RoduxKey].Carousel.SelectedCaptureIndex
		return p[Constants.RoduxKey].Captures[selectedCaptureIndex]
	end)
	local v7 = FFlagCapturesCarouselMomentsButton and FFlagCreateMomentsToast
	local v8

	if v7 then
		v8 = useSelector(function(p)
			return p[Constants.RoduxKey].Captures
		end)
	else
		v8 = nil
	end

	local v9

	if v7 then
		v9 = useSelector(function(p)
			return p[Constants.RoduxKey].Carousel.SelectedCaptureIndex
		end)
	else
		v9 = nil
	end

	local state

	if v7 then
		local setState
		state, setState = React.useState(function()
			return canCreateMoments()
		end)

		React.useEffect(function()
			return Signals.createEffect(function(p)
				GetMomentsCapabilities(p).getCanCreateMoments(p)
				setState(canCreateMoments())
			end)
		end, {})
	else
		state = false
	end

	if v7 then
		React.useEffect(function()
			if v8 == nil or v9 == nil or not state or v8[v9] == nil then
				return
			end

			local sourceUniverseIdSet = {}

			for _, v10 in v do
				local v11 = v8[v9 + v10]
				local v12

				if v11 then
					v12 = getCaptureObject(v11)
				end

				if not v12 or not canCreateMomentFromCapture(v12) or sourceUniverseIdSet[v12.SourceUniverseId] then -- inferred equivalent call
					continue
				end

				sourceUniverseIdSet[v12.SourceUniverseId] = true
				v3(CheckMomentsEligibility(v12.SourceUniverseId))
			end
		end, { v8, v9, state, v3 })
	end

	local v10

	if v7 then
		v10 = React.useMemo(function()
			if v6 == nil then
				return nil
			end

			return getCaptureObject(v6)
		end, { v6 })
	else
		v10 = nil
	end

	local sourceUniverseId

	if v10 then
		sourceUniverseId = v10.SourceUniverseId
	else
		sourceUniverseId = nil
	end

	local v11

	if v7 then
		v11 = useSelector(function(p)
			if sourceUniverseId == nil then
				return false
			end

			return isEligibleForMoments(p[Constants.RoduxKey].MomentsEligibility, sourceUniverseId)
		end)
	else
		v11 = false
	end

	if not v11 then
		v10 = nil
	end

	local v12 = React.useCallback(function(): boolean
		if props.isDisabled then
			return true
		end

		return DateTime.now().UnixTimestampMillis - v5.current < 500
	end, { props.isDisabled })

	local v13 = React.useCallback(function()
		v5.current = DateTime.now().UnixTimestampMillis
	end, {})

	local onActivated = React.useCallback(function()
		if v12() then
			return
		end

		local v14

		if FFlagEnableCapturesGalleryRetrievalCoreScript then
			v14 = { v6 }
		else
			v14 = v6
		end

		getSaveToStoragePermission(v14, props.openPermissionModal, v3)

		v13()
		local v15

		if FFlagEnableCapturesGalleryRetrievalCoreScript then
			v15 = v6.CaptureType == Enum.CaptureType.Video
		else
			v15 = v6.type == CaptureType.Video
		end

		if v15 then
			v2.fireEvent(EventNames.CapturesCarouselVideoSaveToExternalStorageActivated)
		else
			v2.fireEvent(EventNames.CapturesCarouselSaveToExternalStorageActivated)
		end
	end, { v6, v12, v13, props.openPermissionModal })

	local onActivated2 = React.useCallback(function()
		if v12() then
			return
		end

		v13()
		local v14

		if FFlagEnableCapturesGalleryRetrievalCoreScript then
			v14 = v6.CaptureType == Enum.CaptureType.Video
		else
			v14 = v6.type == CaptureType.Video
		end

		if v14 then
			v2.fireEvent(EventNames.CapturesCarouselVideoShareActivated)
		else
			v2.fireEvent(EventNames.CapturesCarouselShareActivated)
		end

		if SocialStopwatch.Stopwatch.get(SocialStopwatch.Events.CaptureShared) == nil then
			SocialStopwatch.Stopwatch.start(SocialStopwatch.Events.CaptureShared)
		end

		v3(ShareCapture(v6, ExternalShareSourceType.CapturesCarousel))
	end, { v6, props.isDisabled, v12, v13 })
	local onActivated3

	if v7 then
		onActivated3 = React.useCallback(function()
			if v10 == nil or v12() then
				return
			end

			v13()

			local HttpService = game:GetService("HttpService")
			local guid = HttpService:GenerateGUID(false)
			v3(StartMomentsCreationFlow(v10, guid, CapturesCarousel))
			v2.fireEvent(EventNames.XExpMomentCreationStarted, {
				creationSessionId = guid,
				source = CapturesCarousel
			})

			v2.fireEvent(EventNames.CapturesCarouselCreateMomentActivated)
		end, { v10, v12, v13, v2.fireEvent, v3 })
	end

	local onActivated4 = React.useCallback(function()
		if v12() then
			return
		end

		v13()
		local v14

		if FFlagEnableCapturesGalleryRetrievalCoreScript then
			v14 = v6.CaptureType == Enum.CaptureType.Video
		else
			v14 = v6.type == CaptureType.Video
		end

		if v14 then
			v2.fireEvent(EventNames.CapturesVideoDeleteActivatedInCarousel)
		else
			v2.fireEvent(EventNames.CapturesDeleteActivatedInCarousel)
		end

		if not getIsDeleteWarningModalOptedOut() then
			v3(DeleteWarningModalOpened())

			return
		end

		assert(props.deleteItem ~= nil, "props.deleteItem should not be nil")
		props.deleteItem()
	end, { v6, props.deleteItem, props.isDisabled, v12, v13 })

	local createElement = React.createElement
	local v14 = {
		AutomaticSize = Enum.AutomaticSize.None,
		BackgroundColor3 = v4.Theme.BackgroundContrast.Color,
		BackgroundTransparency = v4.Theme.BackgroundContrast.Transparency,
		BorderSizePixel = 0,
		LayoutOrder = props.LayoutOrder,
		Size = UDim2.new(1, 0, 0, props.height),
		ZIndex = props.ZIndex
	}
	local v15 = {
		UICorner = React.createElement("UICorner", { CornerRadius = udim3 }),
		UIPadding = React.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, 12),
			PaddingRight = UDim.new(0, 12)
		}),
		Layout = React.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			Padding = udim,
			SortOrder = Enum.SortOrder.LayoutOrder,
			VerticalAlignment = Enum.VerticalAlignment.Center
		}),
		CreateMomentButton = 0,
		SaveButton = 0,
		ShareButton = 0,
		DeleteButton = 0
	}
	local createMomentButton

	if FFlagCapturesCarouselMomentsButton and onActivated3 and v10 and canCreateMomentFromCapture(v10) then -- inferred equivalent call
		createMomentButton = React.createElement(IconButton, {
			backgroundColor = v4.Theme.BackgroundUIContrast,
			icon = Images["icons/brands/moments"],
			layoutOrder = 0,
			onActivated = onActivated3,
			showBackground = false,
			size = udim2
		})
	end

	v15.CreateMomentButton = createMomentButton

	if FFlagEnableCapturesGalleryRetrievalCoreScript then
	end

	v15.SaveButton = React.createElement(IconButton, {
		backgroundColor = v4.Theme.BackgroundUIContrast,
		icon = Images["icons/actions/download_medium"],
		layoutOrder = 1,
		onActivated = onActivated,
		showBackground = false,
		size = udim2
	})

	v15.ShareButton = props.enableShareCaptureCTA and React.createElement(IconButton, {
		backgroundColor = v4.Theme.BackgroundUIContrast,
		icon = Images["icons/actions/share"],
		layoutOrder = 2,
		onActivated = onActivated2,
		showBackground = false,
		size = udim2
	})

	v15.DeleteButton = React.createElement(IconButton, {
		icon = Images["icons/actions/edit/delete"],
		layoutOrder = 4,
		onActivated = onActivated4,
		showBackground = false,
		size = udim2
	})
	return createElement("Frame", v14, v15)
end))
