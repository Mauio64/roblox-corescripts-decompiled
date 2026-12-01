local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local RoactUtils = require("@game/CorePackages/Workspace/Packages/RoactUtils")
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useLocalization = require("@game/CorePackages/Workspace/Packages/Localization").Hooks.useLocalization
local useRoactService = require("@game/CorePackages/Workspace/Packages/RobloxAppHooks").useRoactService
local RoactServiceTags = require("@game/CorePackages/Workspace/Packages/RoactServiceTags")
local roactNetworking = RoactServiceTags.RoactNetworking
local roactAnalytics = RoactServiceTags.RoactAnalytics
require("@luauforge/deferred/gXV")
local tutils = require(CorePackages.Packages.tutils)

local module3 = require("@luauforge/bundled/dXd")
local module4 = require("@luauforge/bundled/dWE")
local setAnimationPreview = require("@luauforge/bundled/dSk").Actions.SetAnimationPreview
local module5 = require("@luauforge/bundled/fLl")
require("@luauforge/bundled/dSj")
require("@luauforge/bundled/dWI")
local module6 = require("@luauforge/deferred/hkO")
local module7 = require("@luauforge/deferred/hkP")

require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")

local v5 = {
	module3.AssetTypeIdStrings.IdleAnimation,
	module3.AssetTypeIdStrings.WalkAnimation,
	module3.AssetTypeIdStrings.RunAnimation,
	module3.AssetTypeIdStrings.JumpAnimation,
	module3.AssetTypeIdStrings.FallAnimation,
	module3.AssetTypeIdStrings.ClimbAnimation,
	module3.AssetTypeIdStrings.SwimAnimation
}

local function getAssetIds(p2)
	local ids = {}

	if p2.items then
		for k, item in p2.items do
			if item.type == module3.ItemType.Asset then
				table.insert(ids, item.id)
			end
		end
	end

	return ids
end

local function getAssetInfoByAssetType(assetInfos, items)
	local result = {}

	for k, item in items do
		local v6 = assetInfos[item]

		if v6 and v6.assetType then
			result[v6.assetType] = v6
		else
			return nil
		end
	end

	return result
end

local function getItemAnimationAssetTypes(p2)
	local itemAnimationAssetTypes = {}

	for k, v6 in v5 do
		if p2[v6] then
			table.insert(itemAnimationAssetTypes, v6)
		end
	end

	return itemAnimationAssetTypes
end

local function selectAssetInfosByAssetType(p2, p3)
	return getAssetInfoByAssetType(p2.AvatarExperience.Common.AssetInfos, p3)
end

local function useItemCardAnimationStates(p2, data)
	local v6 = useRoactService(roactNetworking)
	local v7 = useRoactService(roactAnalytics)
	local v10 = useLocalization({
		[module3.AssetTypeIdStrings.IdleAnimation] = "Feature.Avatar.Label.Idle",
		[module3.AssetTypeIdStrings.WalkAnimation] = "Feature.Avatar.Label.Walk",
		[module3.AssetTypeIdStrings.RunAnimation] = "Feature.Avatar.Label.Run",
		[module3.AssetTypeIdStrings.JumpAnimation] = "Feature.Avatar.Label.Jump",
		[module3.AssetTypeIdStrings.FallAnimation] = "Feature.Avatar.Label.Fall",
		[module3.AssetTypeIdStrings.ClimbAnimation] = "Feature.Avatar.Label.Climb",
		[module3.AssetTypeIdStrings.SwimAnimation] = "Feature.Avatar.Label.Swim"
	})

	local v11 = useDispatch()
	local state, setState = React.useState(1)

	local v12 = React.useMemo(function()
		return getAssetIds(p2)
	end, { p2 })

	local v14 = useSelector(React.useCallback(function(p3)
		return getAssetInfoByAssetType(p3.AvatarExperience.Common.AssetInfos, v12)
	end, { v12 }), tutils.deepEqual)

	local v15 = React.useMemo(function()
		local v16 = v14 or {}
		local result = {}

		for k, v17 in v5 do
			if v16[v17] then
				table.insert(result, v17)
			end
		end

		return result
	end, { v14 })

	local v16 = v15[state]

	local v17 = if v16 and v14 then v14[v16] else nil

	local id = if v17 then v17.id else nil

	React.useEffect(function()
		if module7 then
			return nil
		end

		if id and v16 then
			v11(setAnimationPreview(id, v16))
		end

		return function()
			v11(module4())
		end
	end, { v11, id, v16 })

	local count = #v15
	React.useEffect(function()
		if module7 then
			return nil
		end

		local heartbeatConnection

		if count == 0 then
			heartbeatConnection = nil
		else
			setState(1)
			local v18 = 0
			local RunService = game:GetService("RunService")
			heartbeatConnection = RunService.Heartbeat:Connect(function(dt)
				v18 += dt

				if v18 > 2 then
					v18 -= 2
					setState(function(p3)
						return p3 % count + 1
					end)
				end
			end)
		end

		return function()
			if heartbeatConnection then
				heartbeatConnection:Disconnect()
			end
		end
	end, { count })

	if module7 then
		local v18 = not data or data.previewOnAvatar == nil or data.previewOnAvatar
		local v19 = not data or data.isRunning == nil or data.isRunning
		local ref = React.useRef(nil)
		local v20 = if data then data.onAnimationChanged else nil
		ref.current = v20
		local ref2 = React.useRef(nil)
		local v21 = if data then data.onCycleFinished else nil
		ref2.current = v21

		React.useEffect(function()
			if v18 and v19 then
				if id and v16 then
					v11(setAnimationPreview(id, v16))
				end

				return function()
					v11(module4())
				end
			end

			return nil
		end, { v11, id, v16, v18, v19 })

		React.useEffect(function()
			local current = ref.current

			if id and current then
				current(id)
			end
		end, { id, v18, v19 })

		React.useEffect(function()
			local heartbeatConnection = nil

			if count ~= 0 then
				setState(1)
			end

			if count ~= 0 and v19 then
				local v22 = 1
				local v23 = 0
				local RunService = game:GetService("RunService")
				heartbeatConnection = RunService.Heartbeat:Connect(function(dt)
					v23 += dt

					if v23 > 2 then
						v23 -= 2

						local v24, v25 = module6(v22, count)
						v22 = v24
						setState(v22)
						local current = ref2.current

						if v25 and current then
							current()
						end
					end
				end)
			end

			return function()
				if heartbeatConnection then
					heartbeatConnection:Disconnect()
				end
			end
		end, { count, v18, v19 })
	end

	React.useEffect(function()
		for k, v18 in v12 do
			v11(module5(v6, v7, v18, module3.ItemType.Asset))
		end
	end, { v6, v7, v12, v11 })

	return {
		states = React.useMemo(function()
			local result = {}

			for k, v18 in v15 do
				table.insert(result, {
					isSelected = v18 == v16,
					text = v10[v18]
				})
			end

			return result
		end, { v16, v15, v10 })
	}
end

return useItemCardAnimationStates
