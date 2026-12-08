local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local parent = ProfilePlatform.Parent

local HttpService = game:GetService("HttpService")

local React = require(parent.React)
require(parent.EditProfileBackground)

local AvatarSpin = script.Parent.Parent.AvatarSpin
local AvatarSpinPhysics = require(AvatarSpin.AvatarSpinPhysics)
local CalloutLayout = require(AvatarSpin.CalloutLayout)
local CalloutScoring = require(AvatarSpin.CalloutScoring)
local Easing = require(AvatarSpin.Easing)
require(AvatarSpin.ItemAnchors)
local PinSeparation = require(AvatarSpin.PinSeparation)
local ItemVisibility = require(AvatarSpin.ItemVisibility)
local ViewportProjection = require(AvatarSpin.ViewportProjection)
local GetInspectAvatarSpinIntroStore = require(ProfilePlatform.Stores.GetInspectAvatarSpinIntroStore)
require(script.Parent.SpinnableAvatarViewportView)
require(script.Parent.useSpinDragInput)

local vector2 = Vector2.new(140, 60)

local frozen = table.freeze({})

local function useSpinRenderLoop(data)
	local scene = data.scene
	local physicsRef = data.physicsRef
	local baseCFrameRef = data.baseCFrameRef
	local dragRef = data.dragRef
	local wasThrownRef = data.wasThrownRef
	local isClosingRef = data.isClosingRef
	local focusedIdRef = data.focusedIdRef
	local itemAnchors = data.itemAnchors
	local rankingById = data.rankingById
	local coverageById = data.coverageById
	local runService = data.runService
	local snapHapticOverride = data.snapHapticOverride
	local setShowHint = data.setShowHint

	local state, setState = React.useState({})
	local state2, setState2 = React.useState(false)
	local pinStates, v = React.useBinding({})
	local ref = React.useRef({})
	local ref2 = React.useRef({})

	local ref3 = React.useRef(false)

	local ref4 = React.useRef(false)
	local ref5 = React.useRef({})
	local ref6 = React.useRef({})
	local ref7 = React.useRef(false)
	local ref8 = React.useRef(data.onCalloutsRevealed)
	ref8.current = data.onCalloutsRevealed

	React.useEffect(function()
		ref7.current = true
	end, { data.focusedId })

	local v2 = React.useCallback(function(items, p, p2)
		local current = ref5.current
		local pins = {}
		local v2 = {}
		local v3 = {}

		for _, item in items do
			if current[item.itemId] then
				continue
			end

			if item.weight > CalloutScoring.PIN_WEIGHT then
				table.insert(pins, { id = item.itemId, x = item.position.X, y = item.position.Y })
			end

			local v4 = rankingById[item.itemId]
			local v5 = item.itemId == focusedIdRef.current

			if not (v4 and CalloutScoring.isEligible(item.weight, ref.current[item.itemId] == true, v5)) then
				continue
			end

			local v6 = {
				id = item.itemId,
				x = item.position.X,
				y = item.position.Y,
				score = CalloutScoring.score(item.weight, v4.statusKind, coverageById[item.itemId] or 1, v4.priceRank)
			}
			local v7

			if CalloutScoring.isLastResort(v4.statusKind) and not v5 then
				v7 = v2
			else
				v7 = v3
			end

			table.insert(v7, v6)
		end

		local v4 = {
			viewportSize = p.viewportSize,
			cardSize = vector2,
			margin = 8,
			top = 56,
			bottom = 8,
			gap = 6,
			maxCount = 4,
			avatarRect = ViewportProjection.projectBounds(p2, p),
			pins = pins,
			focusId = focusedIdRef.current,
			previousKeys = ref2.current
		}

		local v5 = CalloutLayout.layout(v3, v4)

		if #v5 == 0 and #v2 > 0 then
			v5 = CalloutLayout.layout(v2, v4)
		end

		local idSet = {}

		for _, v6 in v5 do
			idSet[v6.id] = true
			ref2.current[v6.id] = v6.key
		end

		ref.current = idSet
		return v5
	end, { rankingById, coverageById })

	React.useEffect(function()
		if not (scene and physicsRef.current) then
			return nil
		end

		local character = scene.character
		local current = baseCFrameRef.current
		local raycastCheck = ItemVisibility.createRaycastCheck(scene.worldModel, character)
		local angle = nil
		local total = 0
		local total2 = 0
		local v3 = 0.2
		local v4 = false
		local v5 = nil

		local v6 = snapHapticOverride or function()
			pcall(function()
				if not v5 then
					local hapticEffect = Instance.new("HapticEffect")
					hapticEffect.Type = Enum.HapticEffectType.UIClick
					hapticEffect.Parent = scene.worldModel
					v5 = hapticEffect
				end

				v5:Play()
			end)
		end
		local v7 = true
		local viewportSize = nil
		local v8 = pinStates:getValue()

		local v9 = "InspectAvatarSpin_" .. HttpService:GenerateGUID(false)

		runService:BindToRenderStep(v9, Enum.RenderPriority.Camera.Value + 1, function(p: number)
			local current2 = physicsRef.current
			current2:update(p)

			if current2.angle ~= angle then
				angle = current2.angle
				character:PivotTo(current * CFrame.Angles(0, math.rad(current2.angle), 0))
			end

			local v10 = {
				rootCFrame = character:GetPivot(),
				cameraCFrame = scene.camera.CFrame,
				fieldOfView = scene.camera.FieldOfView,
				viewportSize = scene.viewportFrame.AbsoluteSize
			}

			if v10.viewportSize ~= viewportSize then
				viewportSize = v10.viewportSize
				v7 = true
			end

			if isClosingRef.current then
				if v8 ~= frozen then
					v8 = frozen
					v(frozen)
				end
			else
				local evaluate = ItemVisibility.evaluate(itemAnchors, v10, raycastCheck)
				local v11 = {}

				for _, v12 in evaluate do
					if v12.weight <= CalloutScoring.PIN_WEIGHT then
						continue
					end

					local v13 = rankingById[v12.itemId]

					local v14 = not v13 and 0
						or CalloutScoring.score(
							v12.weight,
							v13.statusKind,
							coverageById[v12.itemId] or 1,
							v13.priceRank
						)

					local v15 = v12.itemId == focusedIdRef.current and 2000000
						or ref.current[v12.itemId] and 1000000
						or 0

					table.insert(v11, {
						id = v12.itemId,
						position = v12.position,
						priority = v14 + v15
					})
				end

				local resolved = PinSeparation.resolve(v11, {
					minDistance = 20,
					hysteresis = 4,
					previouslyHidden = ref5.current
				})

				ref5.current = resolved

				local current3 = focusedIdRef.current
				local v12 = {}

				for _, v13 in evaluate do
					local isFocused = v13.itemId == current3
					local opacity = resolved[v13.itemId] and 0
						or Easing.smoothstep(CalloutScoring.PIN_WEIGHT, 0.55, v13.weight)
					v12[v13.itemId] = {
						position = v13.position,
						opacity = opacity,
						isFocused = isFocused
					}
				end

				if not PinSeparation.pinStatesEqual(v12, v8) then
					v8 = v12
					v(v12)
				end

				if ref7.current then
					ref7.current = false
					v7 = true
				end

				if current2:isSettled() then
					total += p

					v3 -= p

					if ref3.current and not v7 and v3 <= 0 then
						v3 = 0.2
						local v13 = {}

						for k, v14 in v12 do
							if v14.opacity > 0 then
								table.insert(v13, { id = k, x = v14.position.X, y = v14.position.Y })
							end
						end

						local clones = {}

						for _, v14 in ref6.current do
							if v14.id == focusedIdRef.current then
								continue
							end

							local v15 = v12[v14.id]
							local clone = table.clone(v14)

							if v15 then
								clone.anchorX = v15.position.X
								clone.anchorY = v15.position.Y
							end

							table.insert(clones, clone)
						end

						if #CalloutLayout.findProblems(clones, v13) > 0 then
							v7 = true
							total = 0.14
							v3 = 0.5
						end
					end

					if wasThrownRef.current then
						wasThrownRef.current = false
						local angle2 = AvatarSpinPhysics.normalizeAngle(current2.angle)

						if math.abs(angle2 - math.round(angle2 / 90) * 90) < AvatarSpinPhysics.SNAP_TOLERANCE_DEGREES then
							v6()
						end
					end

					if not (v4 or dragRef.current or GetInspectAvatarSpinIntroStore(false).getHasDragged(false)) then
						total2 += p

						if total2 >= 1.5 then
							v4 = true
							setShowHint(true)
						end
					end

					if v7 and total >= 0.14 then
						v7 = false
						ref3.current = true
						local current5 = v2(evaluate, v10, character)
						ref6.current = current5
						setState(current5)
						setState2(true)
						local current4 = ref8.current

						if not ref4.current and #current5 > 0 then
							ref4.current = true

							if current4 then
								current4(current5)
							end
						end
					end
				else
					total = 0
					total2 = 0
					v7 = true
					ref4.current = false

					if ref3.current then
						ref3.current = false
						setState2(false)
					end
				end
			end
		end)

		return function()
			runService:UnbindFromRenderStep(v9)

			if v5 then
				v5:Destroy()
			end
		end
	end, {
		scene,
		itemAnchors,
		rankingById,
		coverageById,
		v2,
		runService,
		pinStates,
		v,
		snapHapticOverride,
		setShowHint
	})

	return {
		placements = state,
		areCalloutsShown = state2,
		pinStates = pinStates,
		revealedRef = ref3,
		placementsRef = ref6
	}
end

return useSpinRenderLoop
