local parent = script.Parent.Parent.Parent
local parent2 = parent.Parent

local MomentsCommon = require(parent2.MomentsCommon)
local React = require(parent2.React)
local RoactUtils = require(parent2.RoactUtils)
local SocialStopwatch = require(parent2.SocialStopwatch)
local UIBlox = require(parent2.UIBlox)

local IconButton = UIBlox.App.Button.IconButton
local Images = UIBlox.App.ImageSet.Images
local useStyle = UIBlox.Core.Style.useStyle

local useAnalytics = require(parent.Analytics.useAnalytics)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useRef = React.useRef
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector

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

local function canCreateMomentFromCapture(p): boolean -- 1 equivalent call inferred from this helper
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
	local v = useAnalytics()
	local v2 = useDispatch()
	local v3 = useStyle()

	local v4 = useRef(0)

	local v5 = useSelector(function(p)
		local selectedCaptureIndex = p[Constants.RoduxKey].Carousel.SelectedCaptureIndex
		return p[Constants.RoduxKey].Captures[selectedCaptureIndex]
	end)
	local v6 = FFlagCapturesCarouselMomentsButton and FFlagCreateMomentsToast
	local v7

	if v6 then
		v7 = useSelector(function(p)
			return p[Constants.RoduxKey].Captures
		end)
	else
		v7 = nil
	end

	if v6 then
		React.useEffect(function()
			if v7 == nil then
				return
			end

			local sourceUniverseIdSet = {}

			for _, v8 in v7 do
				local captureObject = getCaptureObject(v8)

				if not captureObject or sourceUniverseIdSet[captureObject.SourceUniverseId] then
					continue
				end

				sourceUniverseIdSet[captureObject.SourceUniverseId] = true
				v2(CheckMomentsEligibility(captureObject.SourceUniverseId))
			end
		end, { v7, v2 })
	end

	local v8

	if v6 then
		v8 = React.useMemo(function()
			if v5 == nil then
				return nil
			end

			return getCaptureObject(v5)
		end, { v5 })
	else
		v8 = nil
	end

	local sourceUniverseId

	if v8 then
		sourceUniverseId = v8.SourceUniverseId
	else
		sourceUniverseId = nil
	end

	local v9

	if v6 then
		v9 = useSelector(function(p)
			if sourceUniverseId == nil then
				return false
			end

			return isEligibleForMoments(p[Constants.RoduxKey].MomentsEligibility, sourceUniverseId)
		end)
	else
		v9 = false
	end

	if not v9 then
		v8 = nil
	end

	local v10 = React.useCallback(function(): boolean
		if props.isDisabled then
			return true
		end

		return DateTime.now().UnixTimestampMillis - v4.current < 500
	end, { props.isDisabled })

	local v11 = React.useCallback(function()
		v4.current = DateTime.now().UnixTimestampMillis
	end, {})

	local onActivated = React.useCallback(function()
		if v10() then
			return
		end

		local v12

		if FFlagEnableCapturesGalleryRetrievalCoreScript then
			v12 = { v5 }
		else
			v12 = v5
		end

		getSaveToStoragePermission(v12, props.openPermissionModal, v2)

		v11()
		local v13

		if FFlagEnableCapturesGalleryRetrievalCoreScript then
			v13 = v5.CaptureType == Enum.CaptureType.Video
		else
			v13 = v5.type == CaptureType.Video
		end

		if v13 then
			v.fireEvent(EventNames.CapturesCarouselVideoSaveToExternalStorageActivated)
		else
			v.fireEvent(EventNames.CapturesCarouselSaveToExternalStorageActivated)
		end
	end, { v5, v10, v11, props.openPermissionModal })

	local onActivated2 = React.useCallback(function()
		if v10() then
			return
		end

		v11()
		local v12

		if FFlagEnableCapturesGalleryRetrievalCoreScript then
			v12 = v5.CaptureType == Enum.CaptureType.Video
		else
			v12 = v5.type == CaptureType.Video
		end

		if v12 then
			v.fireEvent(EventNames.CapturesCarouselVideoShareActivated)
		else
			v.fireEvent(EventNames.CapturesCarouselShareActivated)
		end

		if SocialStopwatch.Stopwatch.get(SocialStopwatch.Events.CaptureShared) == nil then
			SocialStopwatch.Stopwatch.start(SocialStopwatch.Events.CaptureShared)
		end

		v2(ShareCapture(v5, ExternalShareSourceType.CapturesCarousel))
	end, { v5, props.isDisabled, v10, v11 })
	local onActivated3

	if v6 then
		onActivated3 = React.useCallback(function()
			if v8 == nil or v10() then
				return
			end

			v11()

			local HttpService = game:GetService("HttpService")
			local guid = HttpService:GenerateGUID(false)
			v2(StartMomentsCreationFlow(v8, guid, CapturesCarousel))
			v.fireEvent(EventNames.XExpMomentCreationStarted, {
				creationSessionId = guid,
				source = CapturesCarousel
			})

			v.fireEvent(EventNames.CapturesCarouselCreateMomentActivated)
		end, { v8, v10, v11, v.fireEvent, v2 })
	end

	local onActivated4 = React.useCallback(function()
		if v10() then
			return
		end

		v11()
		local v12

		if FFlagEnableCapturesGalleryRetrievalCoreScript then
			v12 = v5.CaptureType == Enum.CaptureType.Video
		else
			v12 = v5.type == CaptureType.Video
		end

		if v12 then
			v.fireEvent(EventNames.CapturesVideoDeleteActivatedInCarousel)
		else
			v.fireEvent(EventNames.CapturesDeleteActivatedInCarousel)
		end

		if not getIsDeleteWarningModalOptedOut() then
			v2(DeleteWarningModalOpened())

			return
		end

		assert(props.deleteItem ~= nil, "props.deleteItem should not be nil")
		props.deleteItem()
	end, { v5, props.deleteItem, props.isDisabled, v10, v11 })

	local createElement = React.createElement
	local v12 = {
		AutomaticSize = Enum.AutomaticSize.None,
		BackgroundColor3 = v3.Theme.BackgroundContrast.Color,
		BackgroundTransparency = v3.Theme.BackgroundContrast.Transparency,
		BorderSizePixel = 0,
		LayoutOrder = props.LayoutOrder,
		Size = UDim2.new(1, 0, 0, props.height),
		ZIndex = props.ZIndex
	}
	local v13 = {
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

	if FFlagCapturesCarouselMomentsButton and onActivated3 and v8 and canCreateMomentFromCapture(v8) then -- inferred equivalent call
		createMomentButton = React.createElement(IconButton, {
			backgroundColor = v3.Theme.BackgroundUIContrast,
			icon = Images["icons/brands/moments"],
			layoutOrder = 0,
			onActivated = onActivated3,
			showBackground = false,
			size = udim2
		})
	end

	v13.CreateMomentButton = createMomentButton

	if FFlagEnableCapturesGalleryRetrievalCoreScript then
	end

	v13.SaveButton = React.createElement(IconButton, {
		backgroundColor = v3.Theme.BackgroundUIContrast,
		icon = Images["icons/actions/download_medium"],
		layoutOrder = 1,
		onActivated = onActivated,
		showBackground = false,
		size = udim2
	})

	v13.ShareButton = props.enableShareCaptureCTA and React.createElement(IconButton, {
		backgroundColor = v3.Theme.BackgroundUIContrast,
		icon = Images["icons/actions/share"],
		layoutOrder = 2,
		onActivated = onActivated2,
		showBackground = false,
		size = udim2
	})

	v13.DeleteButton = React.createElement(IconButton, {
		icon = Images["icons/actions/edit/delete"],
		layoutOrder = 4,
		onActivated = onActivated4,
		showBackground = false,
		size = udim2
	})
	return createElement("Frame", v12, v13)
end))
