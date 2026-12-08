local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local ModelViewport = require(parent.ModelViewport)
local React = require(parent.React)

local AvatarPreviewConstants = require(script.Parent.AvatarPreviewConstants)
require(AvatarWorkshop.Stores.AvatarStateTypes)
require(AvatarWorkshop.PreBuildFilters.PreBuildFilterTypes)
local AvatarPreviewUtils = require(script.Parent.AvatarPreviewUtils)
require(script.Parent.AvatarPreviewView)
local applyPreBuildFilters = require(script.Parent.applyPreBuildFilters)
local createAvatarModelPool = require(script.Parent.createAvatarModelPool)

local v = {}

local function isSameBuild(p, p2): boolean -- 1 equivalent call inferred from this helper
	return p ~= nil
		and p.avatarState.humanoidDescription == p2.avatarState.humanoidDescription
		and p.avatarState.rigType == p2.avatarState.rigType
		and p.preBuildFilters == p2.preBuildFilters
end

local function getFilteredState(state)
	if not state.isFiltered then
		local filterWaiters = state.filterWaiters

		if filterWaiters then
			table.insert(filterWaiters, coroutine.running())
			coroutine.yield()
		else
			local filterWaiters2 = {}
			state.filterWaiters = filterWaiters2
			local success, result = pcall(applyPreBuildFilters, state.avatarState, state.preBuildFilters)
			state.isFiltered = true

			if success then
				state.filteredState = result
			else
				state.filterError = result
			end

			state.filterWaiters = nil

			for _, callback in filterWaiters2 do
				task.spawn(callback)
			end
		end
	end

	if state.filterError ~= nil then
		error(state.filterError, 0)
	end

	return state.filteredState
end

local framing = { fieldOfViewDeg = AvatarPreviewConstants.FieldOfViewDeg }

local interaction = { rotation = ModelViewport.RotationMode.Yaw }

local function useAvatarPreviewViewModel(data)
	local state, setState = React.useState(nil)
	local v2 = ModelViewport.useModelViewport({
		model = state,
		framing = framing,
		interaction = interaction
	})

	local sceneRefs = v2.sceneRefs
	local refit = v2.refit
	local state2, setState2 = React.useState(true)
	local ref = React.useRef(nil)

	local ref2 = React.useRef(data.onBuildFailed)
	ref2.current = data.onBuildFailed

	React.useEffect(function()
		local avatarModelPool = createAvatarModelPool()
		local v3 = nil
		local flag = false
		local v4 = nil
		local flag2 = false
		local v5 = nil
		local v6 = nil
		local v7 = nil

		local v8 = nil

		local function showSpinnerIfNeeded(p, result) -- 1 equivalent call inferred from this helper
			if
				p == nil
				or p.rigType ~= result.rigType
				or AvatarPreviewUtils.needsClusterComposition(result, p.humanoidDescription)
			then
				setState2(true)
			end
		end

		local function showSpinner()
			setState2(true)
		end

		local function runBuilds()
			flag = true

			while v3 and not flag2 do
				local v9 = v3
				v3 = nil
				v8 = nil

				local v10 = nil
				local success, result = pcall(function()
					local filteredState = getFilteredState(v9)

					if flag2 then
						return nil
					end

					v10 = filteredState
					v8 = filteredState

					local v11 = v4

					if
						v11 == nil
						or v11.rigType ~= filteredState.rigType
						or AvatarPreviewUtils.needsClusterComposition(filteredState, v11.humanoidDescription)
					then
						setState2(true)
					end

					local current = sceneRefs.worldModel.current

					if current then
						return (avatarModelPool.build(filteredState, current, showSpinner))
					end

					return nil
				end)

				if flag2 then
					break
				end

				local v11

				if success then
					v11 = result
				end

				if v11 then
					if v11 == v5 then
						refit()
					else
						v5 = v11
						setState(v11)
					end

					local success2, result2 = pcall(AvatarPreviewUtils.playIdleAnimation, v11)

					if not success2 then
						warn("AvatarPreview failed to play the idle animation:", result2)
					end

					v4 = v10
					v6 = v9
				else
					if not v3 then
						v7 = v6
					end

					if not success then
						warn("AvatarPreview failed to build the avatar:", result)
						local current = ref2.current

						if current then
							local success2, result2 = pcall(function()
								current(v9.avatarState)
							end)

							if not success2 then
								warn("AvatarPreview onBuildFailed threw:", result2)
							end
						end
					end
				end

				if not v3 then
					setState2(false)
				end
			end

			v8 = nil
			flag = false
		end

		ref.current = {
			schedule = function(p)
				if isSameBuild(v7, p) then -- inferred equivalent call
					return
				end

				v7 = p
				v3 = p

				if flag then
					task.spawn(function()
						local success, result = pcall(getFilteredState, p)

						if not success or flag2 or v3 ~= p then
							return
						end

						showSpinnerIfNeeded(v8 or v4, result) -- inferred equivalent call
					end)
				else
					task.spawn(runBuilds)
				end
			end
		}

		return function()
			flag2 = true
			ref.current = nil
			avatarModelPool.destroy()
		end
	end, { refit, sceneRefs.worldModel })

	React.useEffect(function()
		local current = sceneRefs.viewportFrame.current

		if not current then
			return nil
		end

		local v3 = nil
		local function restoreWindowDrag() -- 2 equivalent calls inferred from this helper
			if v3 then
				v3.Interactable = true
				v3 = nil
			end
		end
		local mouseEnterConnection = current.MouseEnter:Connect(function()
			restoreWindowDrag() -- inferred equivalent call
			v3 = AvatarPreviewUtils.disableChromeWindowDrag(current)
		end)
		local mouseLeaveConnection = current.MouseLeave:Connect(restoreWindowDrag)
		return function()
			mouseEnterConnection:Disconnect()
			mouseLeaveConnection:Disconnect()
			restoreWindowDrag() -- inferred equivalent call
		end
	end, { sceneRefs.viewportFrame })

	local preBuildFilters = data.preBuildFilters or v
	React.useEffect(function()
		local current = ref.current

		if current then
			current.schedule({ avatarState = data.avatarState, preBuildFilters = preBuildFilters })
		end
	end, { data.avatarState, preBuildFilters })

	return {
		sceneRefs = sceneRefs,
		inputHandlers = v2.inputHandlers,
		isLoading = state2,
		LayoutOrder = data.LayoutOrder
	}
end

return useAvatarPreviewViewModel
