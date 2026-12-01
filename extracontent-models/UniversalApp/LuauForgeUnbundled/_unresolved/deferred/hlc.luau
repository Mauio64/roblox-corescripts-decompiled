local ContentProvider = game:GetService("ContentProvider")

local RunService = game:GetService("RunService")

local animationAutoplayTuning = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCatalog").Components.loadAnimationAutoplay().AnimationAutoplayTuning
require("@luauforge/deferred/hld")
require("@luauforge/deferred/hlf")
local module = require("@luauforge/deferred/hlh")
require("@luauforge/deferred/hkQ")

local v5 = {}

function v5.wrapTrack(data, callback, p2)
	return {
		getLength = data.getLength,
		stop = function()
			data.fadeOut(p2)
			callback(p2, data.destroy)
		end
	}
end

local function playAnimationOnRig(instance, p2)
	local trackBlendSeconds = animationAutoplayTuning.trackBlendSeconds
	local humanoid = instance:FindFirstChildOfClass("Humanoid")
	local v6 = humanoid:FindFirstChildOfClass("Animator")

	if v6 == nil then
		v6 = Instance.new("Animator")
		v6.Parent = humanoid
	end

	local track = v6:LoadAnimation(p2.animation)
	track.Looped = p2.isLooped
	track:Play(trackBlendSeconds)
	return v5.wrapTrack({
		getLength = function()
			return track.Length
		end,
		fadeOut = function(p3)
			track:Stop(p3)
		end,
		destroy = function()
			track:Destroy()
		end
	}, function(duration, callback)
		task.delay(duration, callback)
	end, trackBlendSeconds)
end

local function getThumbnailCameraDistance(instance)
	if instance:FindFirstChildOfClass("Humanoid") then
		return nil
	end

	local accessory = instance:FindFirstChildOfClass("Accessory")

	if accessory == nil or accessory:FindFirstChildOfClass("MeshPart") then
		return nil
	end

	local thumbnailConfiguration = accessory:FindFirstChild("ThumbnailConfiguration")
	local thumbnailCameraValue = thumbnailConfiguration
		and thumbnailConfiguration:FindFirstChild("ThumbnailCameraValue")

	if thumbnailCameraValue == nil or not thumbnailCameraValue:IsA("CFrameValue") then
		return nil
	end

	local magnitude = thumbnailCameraValue.Value.Position.Magnitude

	if magnitude > 0 and magnitude < 10 then
		return magnitude
	end

	return nil
end

function v5:frameCameraOnModel(instance, p3, data, value)
	local boundingBox, v6 = instance:GetBoundingBox()
	local position = boundingBox.Position
	local v7 = math.rad(self.FieldOfView / 2)

	local v8 = math.atan(math.tan(v7) * (value or 1))
	local thumbnailCameraDistance = getThumbnailCameraDistance(instance)
	local v9

	if p3 == "Rotate" and thumbnailCameraDistance then
		v9 = thumbnailCameraDistance * 1.1 * 0.7002075382097097 / math.tan((math.min(v7, v8)))
	elseif p3 == "Rotate" then
		v9 = (v6 / 2).Magnitude * data.spinFramingPadding / math.sin((math.min(v7, v8)))
	else
		v9 = math.max(v6.Y / 2 / math.tan(v7), v6.X / 2 / math.tan(v8)) * data.animationFramingPadding
	end

	local cameraPitch = data.cameraPitch
	local cameraYaw = data.cameraYaw
	local vector3 = Vector3.new(
		math.sin(cameraYaw) * math.cos(cameraPitch),
		math.sin(cameraPitch),
		-math.cos(cameraYaw) * math.cos(cameraPitch)
	)
	self.CFrame = CFrame.lookAt(position + vector3 * v9, position)
	return position
end

local v6 = {
	buildContent = module.createCachedBuild(8, function(p2, p3)
		return module.build(p2, p3)
	end),
	playAnimation = playAnimationOnRig,
	frameCamera = function(p2, p3, p4, p5)
		return v5.frameCameraOnModel(p2, p3, p4, animationAutoplayTuning, p5)
	end,
	onFrame = function(onHeartbeat)
		local heartbeatConnection = RunService.Heartbeat:Connect(onHeartbeat)
		return function()
			heartbeatConnection:Disconnect()
		end
	end,
	preload = function(p2)
		ContentProvider:PreloadAsync(p2)
	end,
	spawn = function(callback)
		task.spawn(callback)
	end,
	wait = function(duration)
		task.wait(duration)
	end,
	warn = function(...)
		warn(...)
	end
}

function v5.getPlaybackSeconds(p2, p3, p4)
	if p2 <= 0 then
		return p4.unknownLengthPlaySeconds
	end

	if p3 then
		return p2 * math.max(1, (math.ceil(p4.minLoopedPlaySeconds / p2)))
	end

	return p2
end

function v5.start(data, p2)
	local v7 = p2 or v6
	local tuning = v7.tuning or animationAutoplayTuning
	local session = data.session
	local v8 = false
	local v9 = false
	local model = nil
	local v10 = nil
	local v11 = nil
	local v12 = nil
	local v13 = nil

	local function isLive()
		return not v8 and session.isCurrent()
	end

	local function reportStage(p3)
		if data.onStage and not v8 and session.isCurrent() then
			data.onStage(p3)
		end
	end

	local v14 = false

	local function revealAfterWarmUp()
		if v9 or v14 or v8 or not session.isCurrent() then
			return 0
		end

		v14 = true

		if data.onStage and not v8 and session.isCurrent() then
			data.onStage("MotionStarted")
		end

		session.warmUp()
		v7.wait(tuning.warmUpSeconds)
		v14 = false

		if not v8 and session.isCurrent() and not v9 then
			v9 = true

			if data.onStage and not v8 and session.isCurrent() then
				data.onStage("Ready")
			end

			data.onReady()
		end

		return tuning.warmUpSeconds
	end

	local function stopCurrentTrack()
		local v15 = v11
		v11 = nil

		if v15 then
			v15.stop()
		end
	end

	local function play(p3)
		local v15 = v11
		v11 = nil

		if v15 then
			v15.stop()
		end

		local v16 = v7.playAnimation(model, p3)
		v11 = v16
		return v16
	end

	local function waitForLength(p3)
		local total = 0

		while
			p3.getLength() <= 0
			and total < tuning.animationLengthTimeoutSeconds
			and not v8
			and session.isCurrent()
		do
			v7.wait(tuning.animationLengthPollSeconds)
			total += tuning.animationLengthPollSeconds
		end

		local length = p3.getLength()

		if length <= 0 and not v8 and session.isCurrent() and data.onAnimationLengthTimeout then
			data.onAnimationLengthTimeout()
		end

		return length, total
	end

	local function playRequested()
		local v15 = v12

		if v8 or not session.isCurrent() or model == nil or v10 == nil or v15 == nil then
			return
		end

		for k, v16 in v10 do
			if v16.assetId == v15 then
				local v17 = v11
				v11 = nil

				if v17 then
					v17.stop()
				end

				local v18 = v7.playAnimation(model, v16)
				v11 = v18

				if not v9 then
					v7.spawn(function()
						waitForLength(v18)
						revealAfterWarmUp()
					end)
				end

				break
			end
		end
	end

	local function playSequenceForever(animations)
		while not v8 and session.isCurrent() do
			for k, item in animations do
				if v8 or not session.isCurrent() then
					return
				end

				local v15 = v11
				v11 = nil

				if v15 then
					v15.stop()
				end

				local v16 = v7.playAnimation(model, item)
				v11 = v16

				local v17, v18 = waitForLength(v16)
				local v19 = revealAfterWarmUp()

				local v20 = not (v17 > 0) and 0 or v18 + v19

				if not v8 and session.isCurrent() then
					local playbackSeconds = v5.getPlaybackSeconds(v17, item.isLooped, tuning)
					v7.wait((math.max(playbackSeconds - v20, 0)))
				end

				if v11 ~= v16 then
					continue
				end

				local v21 = v11
				v11 = nil

				if v21 then
					v21.stop()
				end
			end

			if v8 or not session.isCurrent() or not data.onCycleFinished then
				continue
			end

			data.onCycleFinished()
		end
	end

	local function rotateForever(instance, position)
		local pivot = instance:GetPivot()
		local v15 = 0
		v13 = v7.onFrame(function(p3)
			if v8 or not session.isCurrent() then
				return
			end

			v15 += p3 * 2 * 3.141592653589793 / tuning.spinPeriodSeconds
			local v16 = v15 >= 6.283185307179586

			if v16 then
				v15 -= 6.283185307179586
			end

			instance:PivotTo(CFrame.new(position) * CFrame.Angles(0, v15, 0) * CFrame.new(-position) * pivot)

			if v16 and data.onCycleFinished then
				data.onCycleFinished()
			end
		end)
		revealAfterWarmUp()
	end

	v7.spawn(function()
		local success, result = pcall(function(): nil
			local clone = table.clone(data.context)
			function clone.onDescriptionFetched()
				if data.onStage and not v8 and session.isCurrent() then
					data.onStage("DescriptionFetched")
				end
			end
			local content = v7.buildContent(data.preview, clone)

			if v8 or not session.isCurrent() then
				content.model:Destroy()
				return nil
			end

			if data.onStage and not v8 and session.isCurrent() then
				data.onStage("ContentBuilt")
			end

			if content.model:FindFirstChildOfClass("Humanoid") then
				content.model:PivotTo(CFrame.identity)
			end

			content.model.Parent = session.worldModel
			model = content.model

			local animations = { content.model }
			local animations2 = content.animations

			if animations2 then
				for k, animation in animations2 do
					table.insert(animations, animation.animation)
				end
			end

			v7.preload(animations)

			if v8 or not session.isCurrent() then
				return nil
			end

			if data.onStage and not v8 and session.isCurrent() then
				data.onStage("AssetsPreloaded")
			end

			local frameCamera = v7.frameCamera(
				session.camera,
				content.model,
				content.motion,
				session.getAspectRatio()
			)

			if content.motion == "Rotate" then
				local model2 = content.model
				local pivot = model2:GetPivot()
				local v15 = 0
				v13 = v7.onFrame(function(p3)
					if v8 or not session.isCurrent() then
						return
					end

					v15 += p3 * 2 * 3.141592653589793 / tuning.spinPeriodSeconds
					local v16 = v15 >= 6.283185307179586

					if v16 then
						v15 -= 6.283185307179586
					end

					model2:PivotTo(CFrame.new(frameCamera) * CFrame.Angles(0, v15, 0) * CFrame.new(-frameCamera) * pivot)

					if v16 and data.onCycleFinished then
						data.onCycleFinished()
					end
				end)
				revealAfterWarmUp()

				return nil
			else
				local animations3 = content.animations or {}

				if #animations3 == 0 then
					error(`no animations for {data.preview.kind} preview`)
				end

				v10 = animations3

				if content.motion == "Requested" then
					playRequested()
					v7.wait(tuning.requestedAnimationTimeoutSeconds)

					if not v8 and session.isCurrent() and v11 == nil then
						error(`no requested animation played for {data.preview.kind} preview`)
					end
				else
					playSequenceForever(animations3)
				end

				return nil
			end
		end)

		if not success then
			v7.warn("AnimationPreviewPlayback: failed to play", result)

			if v8 or not session.isCurrent() then
				return
			end

			if data.onFailed then
				data.onFailed()
			end

			if data.onCycleFinished then
				if tuning.failedTileSkipSeconds > 0 then
					v7.wait(tuning.failedTileSkipSeconds)
				end

				if not v8 and session.isCurrent() then
					data.onCycleFinished()
				end
			end
		end
	end)

	return {
		playAsset = function(p3)
			v12 = p3
			playRequested()
		end,
		stop = function()
			v8 = true

			if v13 then
				v13()
				v13 = nil
			end

			local v15 = v11
			v11 = nil

			if v15 then
				v15.stop()
			end

			if model then
				model:Destroy()
				model = nil
			end
		end
	}
end

return v5
