local CorePackages = game:GetService("CorePackages")

local Signals = require(CorePackages.Packages.Signals)
local AvatarExperienceCatalog = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCatalog")

local animationAutoplayRules = AvatarExperienceCatalog.Components.loadAnimationAutoplay().AnimationAutoplayRules
local module2 = require("@luauforge/deferred/hkW")
local module3 = require("@luauforge/deferred/hlb")
local animationAutoplayTuning = AvatarExperienceCatalog.Components.loadAnimationAutoplay().AnimationAutoplayTuning
local measureAnimationTiles = AvatarExperienceCatalog.Components.loadAnimationAutoplay().measureAnimationTiles

local v5 = {
	getInputMode = module3.getInputMode,
	measure = measureAnimationTiles.measureAnimationTiles,
	isShown = measureAnimationTiles.isTileShown,
	connectEvents = module3.connect,
	isSelectedTileAutoplayEnabled = module2.isSelectedTileAutoplayEnabled,
	isReducedMotion = module3.isReducedMotion,
	delay = function(duration, callback)
		local thread = task.delay(duration, callback)
		return function()
			task.cancel(thread)
		end
	end,
	defer = function(callback)
		task.defer(callback)
	end
}

local function createAnimationAutoplayStore(p2)
	local v6 = p2 or v5
	local tuning = v6.tuning or animationAutoplayTuning
	local signal, v7 = Signals.createSignal(nil)

	local v8 = {}
	local v9 = 0
	local v10 = nil
	local v11 = nil
	local v12 = nil
	local activeReason = nil
	local count = 0
	local count2 = 0
	local v13 = nil
	local v14 = nil
	local set = {}

	local function cancelAdvance()
		if v14 then
			v14()
			v14 = nil
		end
	end

	local function findSelectedKey()
		local v15 = -1
		local selectedKey = nil

		for k, v16 in v8 do
			if not (v16.selectedOrder and v15 < v16.selectedOrder and v6.isShown(v16.frame)) then
				continue
			end

			v15 = v16.selectedOrder
			selectedKey = k
		end

		return selectedKey
	end

	local function refresh()
		local inputMode = v6.getInputMode()
		local v15 = inputMode == "Touch"
		local v16 = if v15 and v6.isSelectedTileAutoplayEnabled() then findSelectedKey() else nil

		if v15 and v16 == nil and not v6.isReducedMotion() then
			local frames = {}

			for k, v17 in v8 do
				frames[k] = v17.frame
			end

			local row = animationAutoplayRules.pickRow(animationAutoplayRules.groupIntoRows(v6.measure(frames)))
			v10 = if row then row.keys else nil
		else
			v10 = nil
		end

		local v17 = if v10 then v10[1] else nil

		if v17 ~= v12 then
			v12 = v17
			v11 = nil
		end

		local activeKey, v18 = animationAutoplayRules.chooseActiveKey({
			inputMode = inputMode,
			selectedKey = v16,
			row = v10,
			rowCurrentKey = v11
		})

		if v18 == "Row" then
			v11 = activeKey
		end

		if (activeKey ~= signal(false) or v18 ~= activeReason) and v14 then
			v14()
			v14 = nil
		end

		activeReason = v18
		v7(activeKey)
	end

	local flag = false
	local function requestRefresh()
		if flag then
			return
		end

		flag = true
		v6.defer(function()
			flag = false
			refresh()
		end)
	end

	local function advanceRow(p3)
		if v10 == nil or signal(false) ~= p3 or activeReason ~= "Row" then
			return
		end

		v11 = animationAutoplayRules.nextInRow(v10, p3)
		refresh()
	end

	return {
		getActiveKey = signal,
		getActiveReason = function()
			return activeReason
		end,
		newKey = function()
			count += 1
			return `animation-autoplay-{count}`
		end,
		register = function(p3, p4)
			if v8[p3] == nil then
				v9 += 1
			end

			v8[p3] = { frame = p4 }

			if v13 == nil then
				v13 = v6.connectEvents(refresh, tuning.rowRefreshSeconds)
			end

			if flag then
				return
			end

			flag = true
			v6.defer(function()
				flag = false
				refresh()
			end)
		end,
		unregister = function(p3)
			if v8[p3] == nil then
				return
			end

			v8[p3] = nil
			v9 -= 1

			if v9 == 0 and v13 then
				v13()
				v13 = nil
			end

			if flag then
				return
			end

			flag = true
			v6.defer(function()
				flag = false
				refresh()
			end)
		end,
		setSelected = function(p3, p4)
			local v15 = v8[p3]

			if v15 == nil or (v15.selectedOrder ~= nil) == p4 then
				return
			end

			if p4 then
				count2 += 1
				v15.selectedOrder = count2
			else
				v15.selectedOrder = nil
			end

			refresh()
		end,
		reportPlaybackFinished = function(p3)
			if v10 == nil or signal(false) ~= p3 or activeReason ~= "Row" or v14 then
				return
			end

			if tuning.rowAdvanceDelaySeconds > 0 then
				v14 = v6.delay(tuning.rowAdvanceDelaySeconds, function()
					v14 = nil
					local v15 = p3

					if v10 ~= nil and signal(false) == v15 then
						if activeReason ~= "Row" then
							return
						end

						v11 = animationAutoplayRules.nextInRow(v10, v15)
						refresh()
					end
				end)
			elseif v10 ~= nil and signal(false) == p3 then
				if activeReason ~= "Row" then
					return
				end

				v11 = animationAutoplayRules.nextInRow(v10, p3)
				refresh()
			end
		end,
		markPreviewFailed = function(p3)
			set[p3] = true
		end,
		hasPreviewFailed = function(p3): boolean
			return set[p3] == true
		end,
		refresh = refresh,
		reset = function()
			if v13 then
				v13()
				v13 = nil
			end

			if v14 then
				v14()
				v14 = nil
			end

			v8 = {}
			v9 = 0
			set = {}
			v10 = nil
			v11 = nil
			v12 = nil
			activeReason = nil
			v7(nil)
		end
	}
end

return createAnimationAutoplayStore
