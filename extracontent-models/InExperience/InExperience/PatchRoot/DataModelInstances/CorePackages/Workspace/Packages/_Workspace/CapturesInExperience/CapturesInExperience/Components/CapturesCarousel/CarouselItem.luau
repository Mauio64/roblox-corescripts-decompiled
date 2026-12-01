local parent = script.Parent.Parent.Parent
local parent2 = parent.Parent

local AppCommonLib = require(parent2.AppCommonLib)
local CapturesCommon = require(parent2.CapturesCommon)
local React = require(parent2.React)
local RobloxAppHooks = require(parent2.RobloxAppHooks)
local UIBlox = require(parent2.UIBlox)
local UserGameSettings = UserSettings():GetService("UserGameSettings")

local memoize = AppCommonLib.memoize

local useScreenSize = RobloxAppHooks.useScreenSize
local useStyle = UIBlox.Core.Style.useStyle

local CaptureType = require(parent.Enums.CaptureType)
local getContentFromObject = CapturesCommon.Utils.getContentFromObject
local getCaptureSize = require(parent.Utils.getCaptureSize)
local MediaPlayer = CapturesCommon.Components.MediaPlayer
require(parent.Types)

local SharedFlags = require(parent2.SharedFlags)
local FFlagUseMediaPlayerInCarousel = SharedFlags.FFlagUseMediaPlayerInCarousel
local FFlagUseRbxstorageInGallery = require(parent.Flags.FFlagUseRbxstorageInGallery)
local FFlagCapturesCarouselMomentsButton = require(parent.Flags.FFlagCapturesCarouselMomentsButton)

local FFlagEnableCapturesGalleryRetrievalCoreScript = require(parent.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)

local v = memoize(function(vector2: Vector2, vector2_2: Vector2)
	local v = vector2.X / vector2.Y

	local v2 = vector2_2.X
	local v3 = math.floor(v2 / v)

	if vector2_2.Y < v3 then
		v3 = vector2_2.Y
		v2 = math.floor(v3 * v)
	end

	return Vector2.new(v2, v3)
end)

local function getDeleteTransitionSize(p) -- 1 equivalent call inferred from this helper
	return UDim2.fromScale(p, p)
end

local function getDeleteTransitionTransparency(p)
	return if UserGameSettings.ReducedMotion then p else 1
end

local function getCapturesItemSize(p)
	if UserGameSettings.ReducedMotion then
		return (UDim2.fromScale(1, 1))
	end

	return (getDeleteTransitionSize(p)) -- inferred equivalent call
end

local function getFullScreenSize(state, p) -- 1 equivalent call inferred from this helper
	local v2 = state.X / state.Y

	local v3 = p.X / v2

	if v3 <= p.Y then
		return UDim2.fromOffset(p.X, v3)
	end

	local v4 = p.Y * v2
	return UDim2.fromOffset(v4, p.Y)
end

return function(props)
	local v2 = useStyle()

	local itemSize = props.itemSize
	local v3, v4 = React.useBinding(0)
	local state, setState = React.useState(Vector2.new(0, 0))
	local v5 = useScreenSize()
	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)
	local state2, setState2 = React.useState(false)

	local imagePadding = props.imagePadding
	local itemIndex = props.itemIndex

	local v6 = React.useCallback(function(p)
		v4(p.AbsolutePosition.X)
	end, { v4 })

	React.useEffect(function()
		return function()
			if ref2.current then
				ref2.current.Video = ""
			end
		end
	end, {})

	React.useEffect(function()
		if FFlagEnableCapturesGalleryRetrievalCoreScript then
			if props.capture.CaptureType == Enum.CaptureType.Screenshot then
				setState(itemSize)
			end
		else
			if props.capture.type == CaptureType.Video then
				return
			end

			task.spawn(function()
				local captureSize = getCaptureSize(props.capture.contentId)

				if captureSize then
					setState(captureSize)
				else
					setState(itemSize)
				end
			end)
		end
	end, { itemSize, props.capture })

	local onLoaded = React.useCallback(function(current)
		ref2.current = current
		local resolution = current.Resolution
		setState(Vector2.new(resolution.X, resolution.Y))
	end, {})

	local v7 = React.useCallback(function(p: number)
		local v7 = itemSize.X / 2
		local v8 = v5.X / 2
		local v9 = p + v7

		local v10 = math.abs(v8 - v9)
		local v11 = v10 < 25 and 0 or v10 - 25

		return math.sign(v8 - v9), (math.min(1, v11 / (itemSize.X - 25)))
	end, { itemSize, itemIndex, v5 })

	local v8 = React.useCallback(function(p: number)
		local _, v8 = v7(p)
		local v9 = v(state, itemSize)

		if v8 == 0 then
			return UDim2.fromOffset(v9.X, v9.Y)
		end

		local v10 = 1 - v8 * (1 - props.unfocusedSizeMultiplier)

		local v11 = v9.Y * v10
		local v12 = v9.X * v10

		local v13 = math.floor(v11)
		local v14 = math.floor(v12)

		return UDim2.fromOffset(v14, v13)
	end, { state, itemSize, props.unfocusedSizeMultiplier, v7 })

	local v9 = React.useCallback(function(p: number)
		local v9, v10 = v7(p)

		if v10 == 0 then
			return UDim2.fromScale(0.5, 0.5)
		end

		local offset = v8(p).X.Offset
		local v11 = (itemSize.X / 2 - imagePadding - offset / 2) * v10

		return UDim2.new(0.5, v11 * v9, 0.5, 0)
	end, { state, imagePadding, itemSize, v5, v7, v8 })

	local transparency = v2.Theme.Overlay.Transparency

	local v10 = React.useCallback(function(p: number)
		local _, v10 = v7(p)
		return 1 - (1 - transparency) * v10
	end, { transparency, v7 })

	local v11 = React.useCallback(function(p)
		local absoluteXPosition = p.absoluteXPosition
		local fadeOutBinding = p.fadeOutBinding

		if UserGameSettings.ReducedMotion and fadeOutBinding then
			return 1
		end

		if fadeOutBinding then
			return (math.min(v10(absoluteXPosition), fadeOutBinding))
		end

		return v10(absoluteXPosition)
	end, { v10 })

	local onExpandCallback = React.useCallback(function()
		if props.onExpandCallback then
			props.onExpandCallback(props.itemIndex)
		end

		setState2(not state2)
	end, { state2, props.onExpandCallback, props.itemIndex })

	local onMuteCallback = React.useCallback(function()
		if props.onMuteCallback then
			props.onMuteCallback()
		end
	end, { props.onMuteCallback })

	local renderOnFailed = React.useCallback(function()
		return (React.createElement("Frame", { Size = UDim2.fromScale(1, 1) }))
	end, {})
	local v12

	if FFlagEnableCapturesGalleryRetrievalCoreScript then
		v12 = props.capture.CaptureType == Enum.CaptureType.Screenshot
	else
		v12 = props.capture.type == CaptureType.Screenshot
	end

	local v13

	if FFlagEnableCapturesGalleryRetrievalCoreScript then
		v13 = props.capture.CaptureType == Enum.CaptureType.Video
	else
		v13 = props.capture.type == CaptureType.Video
	end

	local v14 = FFlagCapturesCarouselMomentsButton and props.isPlaybackPaused == true
	local v15

	if FFlagCapturesCarouselMomentsButton and FFlagUseMediaPlayerInCarousel then
		local isHeld, v16 = React.useBinding(false)

		local ref3 = React.useRef(false)

		v15 = React.useMemo(function()
			return React.joinBindings({ isHeld = isHeld, xPos = v3 }):map(function(p): boolean
				if p.isHeld then
					return false
				end

				local _, v17 = v7(p.xPos)
				return v17 < 0.5
			end)
		end, { v3, v7, isHeld })

		React.useEffect(function()
			if v14 then
				local current = ref.current
				ref3.current = current ~= nil and current.Playing
				v16(true)
			elseif ref3.current or not props.isSelected then
				ref3.current = false
				v16(false)
			end
		end, { v14, props.isSelected })

		React.useEffect(function()
			local current = ref.current

			if v14 or current == nil then
				return
			end

			local playingChangedConnection = current:GetPropertyChangedSignal("Playing"):Connect(function()
				if current.Playing then
					v16(false)
				end
			end)

			return function()
				playingChangedConnection:Disconnect()
			end
		end, { v14 })
	end

	local imageContent

	if FFlagEnableCapturesGalleryRetrievalCoreScript then
		imageContent = getContentFromObject(props.capture)
	else
		imageContent = props.capture.contentId
	end

	local v16

	if FFlagEnableCapturesGalleryRetrievalCoreScript then
		v16 = props.capture
	else
		v16 = props.capture.videoCapture
	end

	local createElement = React.createElement
	local v17 = {
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundTransparency = 1,
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromScale(1, 1),
		[React.Change.AbsolutePosition] = v6
	}
	local v18 = {
		FullScreenOffset = React.createElement("UIPadding", {
			PaddingTop = UDim.new(0, state2 and 16 or 0)
		}),
		CaptureContainer = 0
	}

	local createElement2 = React.createElement
	local v19 = {
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundTransparency = 1,
		Position = 0,
		Size = 0
	}
	local position

	if state2 then
		position = UDim2.fromScale(0.5, 0.5)
	else
		position = v3:map(v9)
	end

	v19.Position = position
	local size

	if state2 then
		size = getFullScreenSize(state, v5) -- inferred equivalent call
	else
		size = v3:map(v8)
	end

	v19.Size = size
	local captureImage

	if v12 then
		local createElement3 = React.createElement
		local v20 = {
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = v2.Theme.BackgroundContrast.Color,
			BackgroundTransparency = FFlagEnableCapturesGalleryRetrievalCoreScript and 0 or 1,
			BorderSizePixel = 0,
			Image = 0,
			ImageContent = 0,
			Position = 0,
			ScaleType = 0,
			Size = 0,
			Visible = 0,
			ZIndex = 1
		}
		local image

		if not FFlagEnableCapturesGalleryRetrievalCoreScript then
			image = imageContent
		end

		v20.Image = image

		if not FFlagEnableCapturesGalleryRetrievalCoreScript then
			imageContent = nil
		end

		v20.ImageContent = imageContent
		v20.Position = UDim2.fromScale(0.5, 0.5)
		local scaleType

		if FFlagEnableCapturesGalleryRetrievalCoreScript then
			scaleType = Enum.ScaleType.Fit
		else
			scaleType = Enum.ScaleType.Crop
		end

		v20.ScaleType = scaleType
		local size2

		if props.fadeOutBinding then
			size2 = props.fadeOutBinding:map(getCapturesItemSize)
		else
			size2 = UDim2.fromScale(1, 1)
		end

		v20.Size = size2

		v20.Visible = state ~= Vector2.new(0, 0)
		captureImage = createElement3("ImageLabel", v20)
	end

	local captureVideo

	if v13 then
		if FFlagUseMediaPlayerInCarousel then
			local createElement3 = React.createElement
			local v20 = {
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundColor3 = v2.Theme.BackgroundContrast.Color,
				BackgroundTransparency = FFlagEnableCapturesGalleryRetrievalCoreScript and 0 or 1,
				BorderSizePixel = 0,
				isOverlayDisabled = not props.isSelected or props.isDisabled,
				isTimeHidden = v5.X > v5.Y and state.Y > state.X and not state2,
				Looped = true,
				onExpandCallback = onExpandCallback,
				onMuteCallback = onMuteCallback,
				onLoaded = onLoaded,
				Playing = props.isSelected and (v15 or v3:map(function(p): boolean
					local _, v20 = v7(p)
					return v20 < 0.5
				end)),
				Position = UDim2.fromScale(0.5, 0.5),
				renderOnFailed = renderOnFailed,
				Size = 0,
				VideoContent = 0,
				videoRef = 0,
				ZIndex = 0
			}
			local size2

			if props.fadeOutBinding then
				size2 = props.fadeOutBinding:map(getCapturesItemSize)
			else
				size2 = UDim2.fromScale(1, 1)
			end

			v20.Size = size2

			v20.VideoContent = getContentFromObject(v16)
			v20.videoRef = ref
			v20.ZIndex = state2 and 5 or 1
			captureVideo = createElement3(MediaPlayer, v20)
		else
			local createElement3 = React.createElement
			local v20 = {}
			v20.AnchorPoint = Vector2.new(0.5, 0.5)
			v20.BackgroundTransparency = 1
			local playing

			if FFlagCapturesCarouselMomentsButton and v14 then
				playing = false
			else
				playing = v3:map(function(p): boolean
					local _, v21 = v7(p)
					return v21 < 0.5
				end)
			end

			v20.Playing = playing

			v20.Position = UDim2.fromScale(0.5, 0.5)
			v20.Looped = true
			local size2

			if props.fadeOutBinding then
				size2 = props.fadeOutBinding:map(getCapturesItemSize)
			else
				size2 = UDim2.fromScale(1, 1)
			end

			v20.Size = size2
			local video

			if not FFlagUseRbxstorageInGallery then
				video = props.capture.contentId
			end

			v20.Video = video
			local videoContent

			if FFlagUseRbxstorageInGallery then
				videoContent = getContentFromObject(props.capture.videoCapture)
			end

			v20.VideoContent = videoContent

			v20.Volume = 0
			v20.ZIndex = 1
			v20[React.Event.Loaded] = onLoaded
			captureVideo = createElement3("VideoFrame", v20)
		end
	end

	local createElement3 = React.createElement
	local v20 = {
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = v2.Theme.Overlay.Color,
		BackgroundTransparency = React.joinBindings({
			absoluteXPosition = v3,
			fadeOutBinding = props.fadeOutBinding
		}):map(v11),
		BorderSizePixel = 0,
		Position = UDim2.fromScale(0.5, 0.5),
		Size = 0,
		ZIndex = 2
	}
	local size2

	if props.fadeOutBinding then
		size2 = props.fadeOutBinding:map(getCapturesItemSize)
	else
		size2 = UDim2.fromScale(1, 1)
	end

	v20.Size = size2
	local children = {
		CaptureImage = captureImage,
		CaptureVideo = captureVideo,
		Overlay = createElement3("Frame", v20),
		TransitionOverlay = React.createElement("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = v2.Theme.BackgroundContrast.Color,
			BackgroundTransparency = not props.transitionBinding and 1 or props.transitionBinding:map(getDeleteTransitionTransparency),
			BorderSizePixel = 0,
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromScale(1, 1),
			ZIndex = 3
		}),
		FullScreenBackground = 0
	}
	local fullScreenBackground

	if FFlagUseMediaPlayerInCarousel and state2 then
		fullScreenBackground = React.createElement("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = v2.Theme.BackgroundContrast.Color,
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(v5.X, v5.Y),
			ZIndex = 4
		})
	end

	children.FullScreenBackground = fullScreenBackground
	v18.CaptureContainer = createElement2("Frame", v19, children)
	return createElement("Frame", v17, v18)
end
