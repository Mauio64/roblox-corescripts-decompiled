local AvatarExperienceCatalog = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCatalog")

local module2 = require("@luauforge/deferred/hkW")
local module3 = require("@luauforge/deferred/hlb")

local function createAnimationAutoplayExposure(data)
	local animationAutoplay = AvatarExperienceCatalog.Components.loadAnimationAutoplay()
	local animationAutoplayRules = animationAutoplay.AnimationAutoplayRules
	local tuning = data.tuning or animationAutoplay.AnimationAutoplayTuning
	local v5 = {}
	local v6 = 0
	local count = 0
	local v7 = nil

	local function stop()
		v5 = {}
		v6 = 0
		local v8 = v7
		v7 = nil

		if v8 then
			v8()
		end
	end

	local function refresh()
		if data.isPending() then
			if v6 == 0 or data.getInputMode() ~= "Touch" or data.isReducedMotion() then
				return
			end

			if animationAutoplayRules.pickRow(animationAutoplayRules.groupIntoRows(data.measure(v5))) then
				data.logExposure()
				v5 = {}
				v6 = 0
				local v8 = v7
				v7 = nil

				if v8 then
					v8()
				end
			end
		else
			v5 = {}
			v6 = 0
			local v8 = v7
			v7 = nil

			if v8 then
				v8()
			end
		end
	end

	return {
		register = function(p2)
			if not data.isPending() then
				return function() end
			end

			count += 1
			local v8 = tostring(count)
			v5[v8] = p2
			v6 += 1

			if v7 == nil then
				local v9 = data.connectEvents(refresh, tuning.rowRefreshSeconds)

				if v6 > 0 then
					v7 = v9
				else
					v9()
				end
			end

			return function()
				if v5[v8] == nil then
					return
				end

				v5[v8] = nil
				v6 -= 1

				if v6 == 0 then
					v5 = {}
					v6 = 0
					local v9 = v7
					v7 = nil

					if v9 then
						v9()
					end
				end
			end
		end,
		refresh = refresh
	}
end

local v5 = nil

return {
	create = createAnimationAutoplayExposure,
	get = function()
		if v5 == nil then
			v5 = createAnimationAutoplayExposure({
				getInputMode = module3.getInputMode,
				isReducedMotion = module3.isReducedMotion,
				measure = AvatarExperienceCatalog.Components.loadAnimationAutoplay().measureAnimationTiles.measureAnimationTiles,
				connectEvents = module3.connect,
				isPending = module2.isExposureLoggingPending,
				logExposure = module2.logExposureOnce
			})
		end

		return v5
	end
}
