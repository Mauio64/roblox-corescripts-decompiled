local TweenService = game:GetService("TweenService")

local AnimationAutoplayTuning = require(script.Parent.AnimationAutoplayTuning)
require(script.Parent.Types)

local color = Color3.fromRGB(218, 203, 173)

local color2 = Color3.fromRGB(170, 170, 170)

local stage = nil
local v = nil
local v2 = nil

local function cancelTween() -- 3 equivalent calls inferred from this helper
	if v2 then
		v2:Cancel()
		v2 = nil
	end
end

local function createStage()
	local animationAutoplayStage = Instance.new("Frame")
	animationAutoplayStage.Name = "AnimationAutoplayStage"
	animationAutoplayStage.Size = UDim2.fromScale(1, 1)
	animationAutoplayStage.BackgroundTransparency = 1
	animationAutoplayStage.Visible = false

	local viewport = Instance.new("ViewportFrame")
	viewport.Name = "Viewport"
	viewport.Size = UDim2.fromScale(1, 1)
	viewport.BackgroundTransparency = 1
	viewport.Ambient = color2
	viewport.LightColor = color
	viewport.LightDirection = Vector3.new(-1, -1, 2)
	viewport.ZIndex = 2
	viewport.Parent = animationAutoplayStage

	local uiCorner = Instance.new("UICorner")
	uiCorner.Parent = viewport

	local worldModel = Instance.new("WorldModel")
	worldModel.Parent = viewport

	local camera = Instance.new("Camera")
	camera.CameraType = Enum.CameraType.Scriptable
	camera.FieldOfView = AnimationAutoplayTuning.cameraFieldOfView
	camera.Parent = viewport
	viewport.CurrentCamera = camera

	animationAutoplayStage.Destroying:Connect(function()
		if stage and stage.frame == animationAutoplayStage then
			stage = nil
			v = nil
		end
	end)

	return {
		frame = animationAutoplayStage,
		viewport = viewport,
		worldModel = worldModel,
		camera = camera,
		corner = uiCorner
	}
end

local function getStage() -- 3 equivalent calls inferred from this helper
	if stage == nil then
		stage = createStage()
	end

	return stage
end

local function reset(data) -- 2 equivalent calls inferred from this helper
	cancelTween() -- inferred equivalent call
	data.worldModel:ClearAllChildren()
	data.frame.Visible = false
	data.viewport.ImageTransparency = 0
end

local AutoplayStage = {}

function AutoplayStage.acquire(parent, p: number)
	local stage2 = getStage() -- inferred equivalent call

	if not pcall(function()
		stage2.frame.Parent = parent
	end) then
		stage = nil
		stage2 = getStage() -- inferred equivalent call

		stage2.frame.Parent = parent
	end

	reset(stage2) -- inferred equivalent call
	stage2.corner.CornerRadius = UDim.new(0, p)

	local v3 = {}
	v = v3
	local function isCurrent(): boolean -- 5 equivalent calls inferred from this helper
		return v == v3
	end

	return {
		worldModel = stage2.worldModel,
		camera = stage2.camera,
		getAspectRatio = function()
			local absoluteSize = stage2.viewport.AbsoluteSize

			if absoluteSize.X > 0 and absoluteSize.Y > 0 then
				return absoluteSize.X / absoluteSize.Y
			end

			return 1
		end,
		warmUp = function()
			if isCurrent() then -- inferred equivalent call
				stage2.viewport.ImageTransparency = 0.99
				stage2.frame.Visible = true
			end
		end,
		show = function()
			if isCurrent() then -- inferred equivalent call
				cancelTween() -- inferred equivalent call
				stage2.viewport.ImageTransparency = 0
				stage2.frame.Visible = true
			end
		end,
		fadeIn = function(tweenInfo, callback)
			if not isCurrent() then -- inferred equivalent call
				return
			end

			cancelTween() -- inferred equivalent call
			stage2.frame.Visible = true
			local tween = TweenService:Create(stage2.viewport, tweenInfo, { ImageTransparency = 0 })
			v2 = tween
			tween.Completed:Connect(function(p2)
				if p2 == Enum.PlaybackState.Completed and isCurrent() then -- inferred equivalent call
					callback()
				end
			end)
			tween:Play()
		end,
		isCurrent = isCurrent,
		release = function()
			if not isCurrent() then -- inferred equivalent call
				return
			end

			v = nil
			reset(stage2) -- inferred equivalent call
			pcall(function()
				stage2.frame.Parent = nil
			end)
		end
	}
end

function AutoplayStage.getFrame()
	return getStage().frame -- inferred equivalent call
end

return AutoplayStage
