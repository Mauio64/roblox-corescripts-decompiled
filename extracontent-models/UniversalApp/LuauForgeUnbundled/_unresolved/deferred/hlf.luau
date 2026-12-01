local RunService = game:GetService("RunService")

local AvatarExperienceAnalytics = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics")

local animationAutoplayTuning = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCatalog").Components.loadAnimationAutoplay().AnimationAutoplayTuning
require("@luauforge/deferred/hkQ")
local module2 = require("@luauforge/deferred/hlg")

local v5 = {
	now = os.clock,
	shouldSample = function()
		return RunService:IsStudio() or math.random(1, 1000) <= animationAutoplayTuning.telemetrySampleRate
	end,
	sendStat = function(p2, p3, p4)
		AvatarExperienceAnalytics.sendAXStat({ statName = p2, deltaMs = p3, metaData = p4 })
	end,
	sendCounter = function(p2, p3)
		AvatarExperienceAnalytics.sendAXCounterV2(p2, p3)
	end
}

local set = {}

return {
	start = function(data, p2)
		local v6 = p2 or v5
		local now = v6.now()
		local shouldSample = v6.shouldSample()
		local v7 = module2(data.preview)

		local v8 = not set[v7]

		local v9 = {}
		local v10 = {}
		local count = 0
		local flag = false

		local v11 = {
			Category = data.preview.kind,
			Subcategory = data.pageGroup or "Unknown",
			Page = data.reason or "Unknown",
			ColdStart = tostring(v8)
		}

		local function elapsedMs()
			return (math.max(0, (math.floor((v6.now() - now) * 1000 + 0.5))))
		end

		return {
			markStage = function(p3)
				if flag or v9[p3] ~= nil then
					return
				end

				v9[p3] = math.max(0, (math.floor((v6.now() - now) * 1000 + 0.5)))
				table.insert(v10, p3)
			end,
			countAnimationLengthTimeout = function()
				if not flag then
					count += 1
				end
			end,
			finish = function(p3)
				if flag then
					return
				end

				flag = true

				if p3 == "Revealed" then
					set[v7] = true
				end

				if not shouldSample then
					return
				end

				for k, v12 in v10 do
					v6.sendStat("AvatarExperience_AutoplayLoad_" .. v12, v9[v12], v11)
				end

				if p3 ~= "Revealed" then
					v6.sendStat(
						"AvatarExperience_AutoplayLoad_" .. p3,
						math.max(0, (math.floor((v6.now() - now) * 1000 + 0.5))),
						v11
					)
				end

				v6.sendCounter("AutoplayLoad_" .. p3, {
					Kind = v11.Category,
					PageGroup = v11.Subcategory,
					Reason = v11.Page,
					ColdStart = v11.ColdStart,
					LastStage = v10[#v10] or "Started"
				})

				if count > 0 then
					v6.sendCounter("AutoplayLoad_AnimationLengthTimeout", {
						Kind = v11.Category
					})
				end
			end
		}
	end,
	resetForTesting = function()
		set = {}
	end
}
