local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

game:DefineFastString("ExperienceStateReplayCameraMode", "RECORDED_POV_VIEWMODEL")

local parent = script.Parent
local CreateTemporaryOverlay = require(parent.CreateTemporaryOverlay)

local FFlagDmctVideoCapturePlaybackClientEnabled = require(parent.Parent.Flags.FFlagDmctVideoCapturePlaybackClientEnabled)

local FFlagExperienceStateReplayRecordedViewportEvent = require(parent.Parent.Flags.FFlagExperienceStateReplayRecordedViewportEvent)

local displayName = nil

local cframe3 = nil

local v = 0
local humanoids = {}
local v2 = 1
local cameraSubject = nil

local v3 = 50

local v4 = Vector3.new(0, 0, 0)
local v5 = nil

local v6 = {}
local v7 = {}
return {
	createSpectatorCamera = function(self)
		local v8 = {}
		local function unbindRenderStep(p) -- 5 equivalent calls inferred from this helper
			local v9 = v6[p]
			RunService:UnbindFromRenderStep(p)
			v6[p] = nil
			local v10 = v7[v9]

			if v9 ~= nil and v9 ~= v8 and v10 ~= nil then
				v10()
			end
		end
		local function bindRenderStep(p, value, StepFreecam) -- 1 equivalent call inferred from this helper
			RunService:BindToRenderStep(p, value, StepFreecam)
			v6[p] = v8
		end
		local function unbindOwnedRenderStep(p) -- 2 equivalent calls inferred from this helper
			if v6[p] == v8 then
				unbindRenderStep(p) -- inferred equivalent call
			end
		end

		local inputFrame = Instance.new("Frame")
		inputFrame.Name = "InputFrame"

		inputFrame.Size = UDim2.new(0.4, 0, 0.15, 0)
		inputFrame.AnchorPoint = Vector2.new(0.5, 0.5)
		inputFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
		inputFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
		inputFrame.BackgroundTransparency = 0.4
		inputFrame.BorderSizePixel = 0
		inputFrame.Visible = false
		inputFrame.Parent = self.screenGui

		local uiListLayout = Instance.new("UIListLayout")
		uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		uiListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
		uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		uiListLayout.Padding = UDim.new(0, 5)
		uiListLayout.Parent = inputFrame

		local speedLabel = Instance.new("TextLabel")
		speedLabel.Name = "SpeedLabel"

		speedLabel.Size = UDim2.new(0.9, 0, 0.3, 0)

		speedLabel.BackgroundTransparency = 1
		speedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		speedLabel.Font = Enum.Font.SourceSans
		speedLabel.TextScaled = true

		speedLabel.Text = "Free Cam Speed (Current: " .. math.floor(v3) .. ") Between 10 And 20000"
		speedLabel.Parent = inputFrame

		local speedTextBox = Instance.new("TextBox")
		speedTextBox.Name = "SpeedTextBox"

		speedTextBox.Size = UDim2.new(0.9, 0, 0.25, 0)

		speedTextBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
		speedTextBox.BackgroundTransparency = 0
		speedTextBox.Text = tostring((math.floor(v3)))
		speedTextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
		speedTextBox.TextScaled = true

		speedTextBox.Font = Enum.Font.SourceSans
		speedTextBox.ClearTextOnFocus = true
		speedTextBox.TextXAlignment = Enum.TextXAlignment.Center
		speedTextBox.Parent = inputFrame

		local applyButton = Instance.new("TextButton")
		applyButton.Name = "ApplyButton"

		applyButton.Size = UDim2.new(0.9, 0, 0.25, 0)

		applyButton.BackgroundColor3 = Color3.fromRGB(70, 130, 180)
		applyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
		applyButton.Text = "Apply Speed"
		applyButton.Font = Enum.Font.SourceSansBold
		applyButton.TextScaled = true

		applyButton.Parent = inputFrame

		applyButton.MouseButton1Click:Connect(function()
			local success, result = pcall(tonumber, speedTextBox.Text)

			if success and type(result) == "number" and result >= 10 and result <= 20000 then
				v3 = result
				speedLabel.Text = "Free Cam Speed (Current: " .. math.floor(v3) .. ") Between 10 And 20000"
			else
				warn("Invalid speed input: " .. speedTextBox.Text .. ". Please enter a number between 10 and 20000.")
				speedTextBox.Text = tostring((math.floor(v3)))
			end
		end)

		local visible = false

		local function updateHumanoidList()
			humanoids = {}

			for _, humanoid in ipairs(workspace:GetDescendants()) do
				if humanoid:IsA("Humanoid") then
					table.insert(humanoids, humanoid)
				end
			end
		end

		local function getCurrentHumanoid() -- 1 equivalent call inferred from this helper
			updateHumanoidList()

			if #humanoids == 0 then
				return nil
			end

			return humanoids[v2]
		end

		local function getNextHumanoid()
			updateHumanoidList()

			if #humanoids == 0 then
				return nil
			end

			v2 = v2 % #humanoids + 1
			return humanoids[v2]
		end

		local function getHumanoidWithName(displayName2) -- 1 equivalent call inferred from this helper
			updateHumanoidList()

			if #humanoids == 0 then
				return nil
			end

			for _, v9 in ipairs(humanoids) do
				if v9.DisplayName == displayName2 then
					return v9
				end
			end

			return nil
		end

		local function StepFreecam(p)
			local v9 = v3

			if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
				v9 = v3 * 3
			end

			local v10 = Vector3.new(0, 0, 0)

			if UserInputService:IsKeyDown(Enum.KeyCode.W) then
				v10 += cframe3.LookVector
			end

			if UserInputService:IsKeyDown(Enum.KeyCode.S) then
				v10 -= cframe3.LookVector
			end

			if UserInputService:IsKeyDown(Enum.KeyCode.D) then
				v10 += cframe3.RightVector
			end

			if UserInputService:IsKeyDown(Enum.KeyCode.A) then
				v10 -= cframe3.RightVector
			end

			if UserInputService:IsKeyDown(Enum.KeyCode.E) then
				v10 += Vector3.new(0, 1, 0)
			end

			if UserInputService:IsKeyDown(Enum.KeyCode.Q) then
				v10 -= Vector3.new(0, 1, 0)
			end

			if v10.Magnitude > 0 then
				v10 = v10.Unit
			end

			local v11 = v10 * v9

			local v12 = 1 - math.exp(-10 * p)
			v4 = v4:Lerp(v11, v12)

			if v11.Magnitude == 0 and v4.Magnitude < 0.1 then
				v4 = Vector3.new(0, 0, 0)
			end

			cframe3 += v4 * p

			if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
				UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter

				local mouseDelta = UserInputService:GetMouseDelta()
				local v13

				if v5 == nil then
					v13 = mouseDelta.X > 700 or mouseDelta.Y > 300
				else
					v13 = false
				end

				local v14

				if v5 == nil then
					v14 = false
				else
					v14 = math.abs(mouseDelta.X - v5.X) > 300 or math.abs(mouseDelta.Y - v5.Y) > 150
				end

				v5 = mouseDelta

				if not (v13 or v14) then
					local cframe = CFrame.Angles(0, math.rad(-mouseDelta.X * 0.4), 0)
					local cframe2 = CFrame.Angles(math.rad(-mouseDelta.Y * 0.4), 0, 0)

					local position = cframe3.Position

					local v15 = cframe * cframe3.Rotation * cframe2

					cframe3 = CFrame.new(position) * v15
				end
			else
				UserInputService.MouseBehavior = Enum.MouseBehavior.Default
			end

			Workspace.CurrentCamera.CFrame = cframe3
		end

		local v9

		if FFlagDmctVideoCapturePlaybackClientEnabled then
			local RecordedPlaybackCamera = require(parent.RecordedPlaybackCamera)
			v9 = RecordedPlaybackCamera.create()
			v7[v8] = v9.clear
		else
			v9 = nil
		end

		local function setCameraMode(p)
			if FFlagDmctVideoCapturePlaybackClientEnabled then
				unbindRenderStep("Freecam") -- inferred equivalent call
				unbindRenderStep("ReplayCam") -- inferred equivalent call
				v9.clear()
			else
				RunService:UnbindFromRenderStep("Freecam")
			end

			UserInputService.MouseBehavior = Enum.MouseBehavior.Default

			inputFrame.Visible = false

			if displayName == nil then
				if Workspace.CurrentCamera.CameraSubject == nil then
					p = math.max(1, p)
				else
					displayName = Workspace.CurrentCamera.CameraSubject.DisplayName
				end
			end

			if p == 0 then
				Workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
				local cameraSubject2
				cameraSubject2 = getHumanoidWithName(displayName) -- inferred equivalent call

				if cameraSubject2 == nil then
					warn("Default humanoid not found: " .. tostring(displayName))
					setCameraMode(1)
				else
					Workspace.CurrentCamera.CameraSubject = cameraSubject2
					CreateTemporaryOverlay.showOverlay("Default Camera", 2, self.screenGui)
				end
			elseif p == 1 then
				Workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable
				Workspace.CurrentCamera.CameraSubject = nil
				cframe3 = Workspace.CurrentCamera.CFrame

				if FFlagDmctVideoCapturePlaybackClientEnabled then
					bindRenderStep("Freecam", Enum.RenderPriority.Camera.Value, StepFreecam) -- inferred equivalent call
				else
					RunService:BindToRenderStep("Freecam", Enum.RenderPriority.Camera.Value, StepFreecam)
				end

				inputFrame.Visible = visible
				speedTextBox.Text = tostring((math.floor(v3)))
				speedLabel.Text = "Free Cam Speed (Current: " .. math.floor(v3) .. ") Between 10 And 20000"
				CreateTemporaryOverlay.showOverlay("Free Camera", 2, self.screenGui)
			elseif p == 2 then
				cameraSubject = getCurrentHumanoid() -- inferred equivalent call

				if cameraSubject then
					Workspace.CurrentCamera.CameraType = Enum.CameraType.Follow
					Workspace.CurrentCamera.CameraSubject = cameraSubject
					CreateTemporaryOverlay.showOverlay("Follow " .. cameraSubject.DisplayName, 2, self.screenGui)
				else
					v = 0
					setCameraMode(0)
				end
			end
		end

		local function cycleCameraMode() -- 1 equivalent call inferred from this helper
			v = (v + 1) % 3
			setCameraMode(v)
		end

		local function onInputBegan(p, p2)
			if p2 then
				return
			end

			if p.KeyCode == Enum.KeyCode.C then
				cycleCameraMode() -- inferred equivalent call
			end

			if p.KeyCode == Enum.KeyCode.N and v == 2 then
				updateHumanoidList()

				if #humanoids ~= 0 then
					v2 = v2 % #humanoids + 1
					local _ = humanoids[v2]
				end

				setCameraMode(2)
			end

			if p.KeyCode == Enum.KeyCode.V and v == 1 then
				visible = not visible
				inputFrame.Visible = visible

				if visible then
					speedTextBox:CaptureFocus()
				else
					speedTextBox:ReleaseFocus()
				end
			end
		end

		updateHumanoidList()

		if FFlagDmctVideoCapturePlaybackClientEnabled then
			local inputBeganConnection = UserInputService.InputBegan:Connect(onInputBegan)

			function self.activateFollowRecordedCamera(flag: boolean?)
				unbindRenderStep("Freecam") -- inferred equivalent call
				unbindRenderStep("ReplayCam") -- inferred equivalent call
				UserInputService.MouseBehavior = Enum.MouseBehavior.Default
				inputFrame.Visible = false
				v9.activate(game:GetFastString("ExperienceStateReplayCameraMode"), bindRenderStep, flag)
			end
			self.hasSyncedRecordedCamera = v9.hasSyncedRecordedCamera
			self.noteSourceClockFrameApplied = v9.noteAppliedProjection

			if FFlagExperienceStateReplayRecordedViewportEvent then
				self.resetRecordedScreenContext = v9.resetRecordedScreenContext
			end

			self.screenGui.Destroying:Connect(function()
				inputBeganConnection:Disconnect()

				if FFlagExperienceStateReplayRecordedViewportEvent then
					v9.destroy()
				end

				self.activateFollowRecordedCamera = nil
				self.hasSyncedRecordedCamera = nil
				self.noteSourceClockFrameApplied = nil

				if FFlagExperienceStateReplayRecordedViewportEvent then
					self.resetRecordedScreenContext = nil
				end

				local v10 = v6.Freecam == v8 or v6.ReplayCam == v8
				local v11 = v7[v8]
				unbindOwnedRenderStep("Freecam") -- inferred equivalent call
				unbindOwnedRenderStep("ReplayCam") -- inferred equivalent call

				if v10 and v11 ~= nil then
					v11()
				end

				v7[v8] = nil
			end)
		else
			UserInputService.InputBegan:Connect(onInputBegan)
		end
	end
}
