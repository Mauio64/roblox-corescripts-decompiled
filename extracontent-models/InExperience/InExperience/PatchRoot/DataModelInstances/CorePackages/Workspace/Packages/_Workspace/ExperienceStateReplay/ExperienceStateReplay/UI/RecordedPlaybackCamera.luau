local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")

local CreateTemporaryOverlay = require(script.Parent.CreateTemporaryOverlay)
local AimAlignmentProbe = require(script.Parent.AimAlignmentProbe)
local RecordedReticleAlignment = require(script.Parent.RecordedReticleAlignment)
local defineFastFlag = game:DefineFastFlag("ExperienceStateReplayAimAlignmentProbe", false)

local defineFastFlag2 = game:DefineFastFlag("ExperienceStateReplayCenterRecordedReticle", false)

local FFlagExperienceStateReplayRestoreRecordedClothing = require(script.Parent.Parent.Flags.FFlagExperienceStateReplayRestoreRecordedClothing)

local FFlagExperienceStateReplayUseRecordedCurrentCamera = require(script.Parent.Parent.Flags.FFlagExperienceStateReplayUseRecordedCurrentCamera)

return {
	create = function()
		local v = {}
		local firstPersonViewmodel = nil
		local v2 = false
		local descendantAddedConnection = nil
		local descendantRemovingConnection = nil
		local v3 = {}
		local v4 = nil
		local v5 = nil
		local v6 = false
		local v7 = nil
		local count = 0

		local v8 = nil

		local v9 = false
		local v10 = false
		local count2 = 0
		local v11 = RecordedReticleAlignment.create()
		local v12 = false
		local folder = nil
		local v13 = {}
		local v14 = { "BasePart", "Decal", "Beam", "ParticleEmitter", "Trail" }

		local function clearRecordedPovCameraState() -- 2 equivalent calls inferred from this helper
			if v4 ~= nil then
				local camera = v4.camera

				if camera.Parent ~= nil then
					camera.CameraType = v4.cameraType
					camera.CameraSubject = v4.cameraSubject
					camera.Focus = v4.focus
					camera.FieldOfView = v4.fieldOfView
				end

				v4 = nil
			end

			v5 = nil
		end

		local function captureRecordedPovCameraState(currentCamera)
			if v4 ~= nil and v4.camera == currentCamera then
				return
			end

			clearRecordedPovCameraState() -- inferred equivalent call
			v7 = nil
			count = 0

			if v8 ~= nil and v8.camera ~= currentCamera then
				v8 = nil
			end

			v4 = {
				camera = currentCamera,
				cameraType = currentCamera.CameraType,
				cameraSubject = currentCamera.CameraSubject,
				focus = currentCamera.Focus,
				fieldOfView = currentCamera.FieldOfView
			}
		end

		local function restoreViewmodelPart(p, part) -- 3 equivalent calls inferred from this helper
			local originalProperty = p.originalProperties[part]

			if originalProperty ~= nil then
				if originalProperty.anchored ~= nil and part:IsA("BasePart") then
					part.Anchored = originalProperty.anchored
				end

				part.LocalTransparencyModifier = originalProperty.localTransparencyModifier
			end
		end

		local function hasLocalTransparencyModifier(part): boolean -- 1 equivalent call inferred from this helper
			for _, className in v14 do
				if part:IsA(className) then
					return true
				end
			end

			return false
		end

		local function removeCachedViewmodelPart(data, descendant) -- 1 equivalent call inferred from this helper
			local partIndice = data.partIndices[descendant]

			if partIndice == nil then
				return
			end

			local part = data.parts[#data.parts]
			data.parts[partIndice] = part
			data.parts[#data.parts] = nil
			data.partIndices[descendant] = nil

			if part ~= descendant then
				data.partIndices[part] = partIndice
			end

			data.originalProperties[descendant] = nil
		end

		local function getViewmodelParts(folder2)
			local v15 = v[folder2]

			if v15 ~= nil then
				return v15.parts
			end

			local v16 = { parts = {}, partIndices = {}, originalProperties = {} }

			local function addPart(part)
				if hasLocalTransparencyModifier(part) and v16.partIndices[part] == nil then -- inferred equivalent call
					table.insert(v16.parts, part)
					v16.partIndices[part] = #v16.parts
					local originalProperties = v16.originalProperties
					local anchored

					if part:IsA("BasePart") then
						anchored = part.Anchored
					end

					originalProperties[part] = {
						anchored = anchored,
						localTransparencyModifier = part.LocalTransparencyModifier
					}
				end
			end

			for _, descendant in folder2:GetDescendants() do
				addPart(descendant)
			end

			v16.descendantAdded = folder2.DescendantAdded:Connect(addPart)
			v16.descendantRemoving = folder2.DescendantRemoving:Connect(function(descendant)
				restoreViewmodelPart(v16, descendant) -- inferred equivalent call
				removeCachedViewmodelPart(v16, descendant) -- inferred equivalent call
			end)
			v[folder2] = v16
			return v16.parts
		end

		local function clearViewmodelPartState(p)
			local v15 = v[p]

			if v15 == nil then
				return
			end

			v15.descendantAdded:Disconnect()
			v15.descendantRemoving:Disconnect()

			for k in v15.originalProperties do
				restoreViewmodelPart(v15, k) -- inferred equivalent call
			end

			v[p] = nil
		end

		local function clearViewmodelPartStates()
			local v15 = v
			v = {}

			for _, v16 in v15 do
				v16.descendantAdded:Disconnect()
				v16.descendantRemoving:Disconnect()

				for k in v16.originalProperties do
					restoreViewmodelPart(v16, k) -- inferred equivalent call
				end
			end

			firstPersonViewmodel = nil
			v2 = false
			v3 = {}

			if descendantAddedConnection ~= nil then
				descendantAddedConnection:Disconnect()
				descendantAddedConnection = nil
			end

			if descendantRemovingConnection ~= nil then
				descendantRemovingConnection:Disconnect()
				descendantRemovingConnection = nil
			end
		end

		local function clearHiddenAvatarParts() -- 2 equivalent calls inferred from this helper
			for k, localTransparencyModifier in v13 do
				k.LocalTransparencyModifier = localTransparencyModifier
			end

			v13 = {}
			folder = nil
		end

		local function clear() -- 1 equivalent call inferred from this helper
			clearHiddenAvatarParts() -- inferred equivalent call
			clearViewmodelPartStates()
			clearRecordedPovCameraState() -- inferred equivalent call
			v6 = false
			v7 = nil
			v8 = nil
			v9 = false
			count = 0
			v10 = false
			count2 = 0
			v11.clear()
			v12 = false
		end

		local function considerFirstPersonViewmodel(model)
			if not model:IsA("Model") or model.Name ~= "FirstPerson" then
				return
			end

			if firstPersonViewmodel ~= nil and firstPersonViewmodel ~= model then
				local v15 = firstPersonViewmodel
				clearViewmodelPartState(v15)

				if v15:IsDescendantOf(Workspace) then
					v3[v15] = true
				end
			end

			firstPersonViewmodel = model
			v3[model] = nil
		end

		local function reconsiderPendingFirstPersonModels(ancestor)
			local v15 = v3
			v3 = {}

			for model in v15 do
				if not (model:IsDescendantOf(Workspace) and (ancestor == nil or not model:IsDescendantOf(ancestor)) and model:IsA("Model") and model.Name == "FirstPerson") then
					continue
				end

				if firstPersonViewmodel ~= nil and firstPersonViewmodel ~= model then
					local v16 = firstPersonViewmodel
					clearViewmodelPartState(v16)

					if v16:IsDescendantOf(Workspace) then
						v3[v16] = true
					end
				end

				firstPersonViewmodel = model
				v3[model] = nil
			end
		end

		local function findFirstPersonViewmodel()
			if firstPersonViewmodel ~= nil then
				if firstPersonViewmodel:IsDescendantOf(Workspace) then
					return firstPersonViewmodel
				end

				local v15 = firstPersonViewmodel
				clearViewmodelPartState(v15)
				firstPersonViewmodel = nil
				reconsiderPendingFirstPersonModels(v15)
			end

			if descendantAddedConnection == nil then
				descendantAddedConnection = Workspace.DescendantAdded:Connect(considerFirstPersonViewmodel)
				descendantRemovingConnection = Workspace.DescendantRemoving:Connect(function(descendant)
					v3[descendant] = nil

					if descendant == firstPersonViewmodel then
						clearViewmodelPartState(descendant)
						firstPersonViewmodel = nil
						reconsiderPendingFirstPersonModels(descendant)
					end
				end)
			end

			local viewModels = Workspace:FindFirstChild("ViewModels")
			local firstPerson = viewModels and viewModels:FindFirstChild("FirstPerson")

			if firstPerson == nil or not firstPerson:IsA("Model") then
				if not v2 then
					v2 = true

					for _, model in Workspace:GetDescendants() do
						if not (model:IsA("Model") and model.Name == "FirstPerson") then
							continue
						end

						if firstPersonViewmodel ~= nil and firstPersonViewmodel ~= model then
							local v15 = firstPersonViewmodel
							clearViewmodelPartState(v15)

							if v15:IsDescendantOf(Workspace) then
								v3[v15] = true
							end
						end

						firstPersonViewmodel = model
						v3[model] = nil
					end
				end
			else
				firstPersonViewmodel = firstPerson
				v3[firstPerson] = nil
			end

			return firstPersonViewmodel
		end

		local function findRecordedCamera(currentCamera)
			if v9 and currentCamera.Name == "Camera" and currentCamera.Parent == Workspace then
				v5 = currentCamera
				return currentCamera
			end

			local v15

			if v5 == nil or v5 == currentCamera then
				v15 = false
			else
				v15 = v5:IsDescendantOf(Workspace)
			end

			if v15 and v5.Name == "Camera" then
				return v5
			end

			v5 = nil

			for _, camera in Workspace:GetChildren() do
				if camera:IsA("Camera") and camera ~= currentCamera and camera.Name == "Camera" then
					v5 = camera
					return v5
				end
			end

			return nil
		end

		local function isUnsetFocus(cframe: CFrame): boolean -- 2 equivalent calls inferred from this helper
			return cframe == CFrame.new() or cframe == CFrame.new(0, 0, -5)
		end

		local function stepAvatarVisibility(currentCamera)
			if currentCamera == nil then
				return
			end

			local position = currentCamera.CFrame.Position
			local v15 = 1.8
			local v16 = nil

			for _, v17 in Players:GetPlayers() do
				local character = v17.Character

				if not (v17 ~= Players.LocalPlayer and character ~= nil) then
					continue
				end

				local head = character:FindFirstChild("Head")

				if not (head ~= nil and head:IsA("BasePart")) then
					continue
				end

				local magnitude = (head.Position - position).Magnitude

				if not (magnitude < v15) then
					continue
				end

				v16 = character
				v15 = magnitude
			end

			if v16 ~= folder then
				clearHiddenAvatarParts() -- inferred equivalent call

				if v16 ~= nil then
					print("[CAMVIS] hiding camera-occupying avatar distance=" .. tostring(v15))
				end

				folder = v16
			end

			if folder == nil then
				return
			end

			for k, localTransparencyModifier in v13 do
				if k:IsDescendantOf(folder) then
					continue
				end

				k.LocalTransparencyModifier = localTransparencyModifier
				v13[k] = nil
			end

			for _, descendant in folder:GetDescendants() do
				if not ((descendant:IsA("BasePart") or descendant:IsA("Decal")) and descendant:FindFirstAncestorOfClass("Tool") == nil) then
					continue
				end

				if v13[descendant] == nil then
					v13[descendant] = descendant.LocalTransparencyModifier
				end

				descendant.LocalTransparencyModifier = 1
			end
		end

		local function syncRecordedCamera()
			local currentCamera = Workspace.CurrentCamera

			if currentCamera == nil then
				return
			end

			local recordedCamera = findRecordedCamera(currentCamera)

			if recordedCamera ~= nil then
				captureRecordedPovCameraState(currentCamera)
				currentCamera.CameraType = Enum.CameraType.Scriptable
				currentCamera.CameraSubject = nil

				if recordedCamera == currentCamera then
					if v8 ~= nil and v8.camera == currentCamera then
						if currentCamera.CFrame ~= v8.cframe then
							currentCamera.CFrame = v8.cframe
						end

						if currentCamera.Focus ~= v8.focus then
							currentCamera.Focus = v8.focus
						end

						if currentCamera.FieldOfView ~= v8.fieldOfView then
							currentCamera.FieldOfView = v8.fieldOfView
						end
					end
				else
					v6 = true
					currentCamera.CFrame = recordedCamera.CFrame
					local focus = recordedCamera.Focus

					if isUnsetFocus(focus) then -- inferred equivalent call
						focus = recordedCamera.CFrame
					end

					currentCamera.Focus = focus
					currentCamera.FieldOfView = recordedCamera.FieldOfView
				end
			end
		end

		local function stepRecordedPov()
			syncRecordedCamera()
			local currentCamera = Workspace.CurrentCamera

			if FFlagExperienceStateReplayRestoreRecordedClothing then
				stepAvatarVisibility(currentCamera)
			end

			if currentCamera ~= nil and v5 == nil then
				local cframe = currentCamera.CFrame

				if v7 ~= nil and cframe ~= v7 then
					count += 1

					if count >= 3 and not v6 then
						v6 = true
						print("[CAMDRV] synchronized moving in-place playback camera")
					end
				end

				v7 = cframe
			end

			if defineFastFlag2 and not v12 then
				local success, result = pcall(
					v11.step,
					currentCamera,
					currentCamera and findRecordedCamera(currentCamera)
				)

				if not success then
					v12 = true
					warn("[AIMALIGN] reticle correction failed: " .. tostring(result))
				end
			end

			if defineFastFlag then
				count2 += 1

				if count2 % 300 == 1 then
					local success, result = pcall(
						AimAlignmentProbe.sample,
						currentCamera,
						currentCamera and findRecordedCamera(currentCamera)
					)

					if not success then
						warn("[AIMALIGN] probe failed: " .. tostring(result))
					end
				end
			end

			if not v10 then
				return
			end

			local firstPersonViewmodel2 = findFirstPersonViewmodel()

			if currentCamera == nil then
				return
			end

			for _, part in firstPersonViewmodel2 == nil and {} or getViewmodelParts(firstPersonViewmodel2) do
				if part:IsA("BasePart") then
					part.Anchored = true
				end

				part.LocalTransparencyModifier = 0
			end
		end

		return {
			activate = function(value, callback, p)
				clear() -- inferred equivalent call
				v9 = FFlagExperienceStateReplayUseRecordedCurrentCamera and p == true

				local v15 = string.gsub(value or "RECORDED_POV_VIEWMODEL", "^%s+", "")
				local v16 = string.gsub(v15, "%s+$", "")
				local v17 = v16 == "" and "RECORDED_POV_VIEWMODEL" or v16

				if v17 ~= "RECORDED_POV" and v17 ~= "RECORDED_POV_VIEWMODEL" then
					warn("Unsupported headless replay camera mode: " .. v17 .. "; using RECORDED_POV_VIEWMODEL")
					v17 = "RECORDED_POV_VIEWMODEL"
				end

				v10 = v17 == "RECORDED_POV_VIEWMODEL"
				CreateTemporaryOverlay.hideOverlay()
				callback("ReplayCam", Enum.RenderPriority.Last.Value, stepRecordedPov)

				if v9 then
					local currentCamera = Workspace.CurrentCamera

					if currentCamera ~= nil and findRecordedCamera(currentCamera) == currentCamera then
						syncRecordedCamera()
					end
				end
			end,
			clear = clear,
			hasSyncedRecordedCamera = function()
				return v6
			end,
			noteAppliedProjection = function()
				if not v9 then
					return
				end

				local currentCamera = Workspace.CurrentCamera

				if currentCamera == nil or findRecordedCamera(currentCamera) ~= currentCamera then
					return
				end

				local focus = currentCamera.Focus
				local v15 = {
					camera = currentCamera,
					cframe = currentCamera.CFrame,
					focus = 0,
					fieldOfView = 0
				}

				if isUnsetFocus(focus) then -- inferred equivalent call
					focus = currentCamera.CFrame
				end

				v15.focus = focus
				v15.fieldOfView = currentCamera.FieldOfView
				v8 = v15

				if not v6 then
					v6 = true
					print("[CAMDRV] synchronized recorded CurrentCamera from the source clock")
				end
			end
		}
	end
}
