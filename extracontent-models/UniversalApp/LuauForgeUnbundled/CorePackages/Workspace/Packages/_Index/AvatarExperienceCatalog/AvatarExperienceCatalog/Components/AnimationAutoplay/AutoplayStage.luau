local TweenService = game:GetService("TweenService")

local AnimationAutoplayTuning = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceCatalog/AvatarExperienceCatalog/Components/AnimationAutoplay/AnimationAutoplayTuning")
require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceCatalog/AvatarExperienceCatalog/Components/AnimationAutoplay/Types")

local color = Color3.fromRGB(218, 203, 173)

local color2 = Color3.fromRGB(170, 170, 170)

local stage = nil
local v5 = nil
local v6 = nil

local function cancelTween()
	if v6 then
		v6:Cancel()
		v6 = nil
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
			v5 = nil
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

local function getStage()
	if stage == nil then
		stage = createStage()
	end

	return stage
end

local function reset(data)
	if v6 then
		v6:Cancel()
		v6 = nil
	end

	data.worldModel:ClearAllChildren()
	data.frame.Visible = false
	data.viewport.ImageTransparency = 0
end

return {
	acquire = function(parent, p2)
		if stage == nil then
			stage = createStage()
		end

		local v7 = stage

		if not pcall(function()
			v7.frame.Parent = parent
		end) then
			stage = nil

			if stage == nil then
				stage = createStage()
			end

			v7 = stage

			v7.frame.Parent = parent
		end

		local v8 = v7

		if v6 then
			v6:Cancel()
			v6 = nil
		end

		v8.worldModel:ClearAllChildren()
		v8.frame.Visible = false
		v8.viewport.ImageTransparency = 0

		v7.corner.CornerRadius = UDim.new(0, p2)

		local v9 = {}
		v5 = v9
		local function isCurrent(): boolean
			return v5 == v9
		end

		return {
			worldModel = v7.worldModel,
			camera = v7.camera,
			getAspectRatio = function()
				local absoluteSize = v7.viewport.AbsoluteSize

				if absoluteSize.X > 0 and absoluteSize.Y > 0 then
					return absoluteSize.X / absoluteSize.Y
				end

				return 1
			end,
			warmUp = function()
				if v5 == v9 then
					v7.viewport.ImageTransparency = 0.99
					v7.frame.Visible = true
				end
			end,
			show = function()
				if v5 == v9 then
					if v6 then
						v6:Cancel()
						v6 = nil
					end

					v7.viewport.ImageTransparency = 0
					v7.frame.Visible = true
				end
			end,
			fadeIn = function(tweenInfo, callback)
				if v5 ~= v9 then
					return
				end

				if v6 then
					v6:Cancel()
					v6 = nil
				end

				v7.frame.Visible = true
				local tween = TweenService:Create(v7.viewport, tweenInfo, {
					ImageTransparency = 0
				})
				v6 = tween
				tween.Completed:Connect(function(p3)
					if p3 == Enum.PlaybackState.Completed and v5 == v9 then
						callback()
					end
				end)
				tween:Play()
			end,
			isCurrent = isCurrent,
			release = function()
				if v5 ~= v9 then
					return
				end

				v5 = nil
				local v10 = v7

				if v6 then
					v6:Cancel()
					v6 = nil
				end

				v10.worldModel:ClearAllChildren()
				v10.frame.Visible = false
				v10.viewport.ImageTransparency = 0

				pcall(function()
					v7.frame.Parent = nil
				end)
			end
		}
	end,
	getFrame = function()
		if stage == nil then
			stage = createStage()
		end

		return stage.frame
	end
}
