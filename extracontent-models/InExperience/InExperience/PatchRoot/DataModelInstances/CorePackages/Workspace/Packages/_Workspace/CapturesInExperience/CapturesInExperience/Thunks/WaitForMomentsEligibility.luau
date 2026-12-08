local parent = script.Parent.Parent

local CheckMomentsEligibility = require(parent.Thunks.CheckMomentsEligibility)
local Constants = require(parent.Constants)

local FFlagCapturesInExpLazyMomentsEligibility = require(parent.Flags.FFlagCapturesInExpLazyMomentsEligibility)
local v

if FFlagCapturesInExpLazyMomentsEligibility then
	v = setmetatable({}, { __mode = "k" })
else
	v = nil
end

return function(p: number, p2: number, p3: number?)
	return function(object)
		local v2 = v[object] or {}
		v[object] = v2
		local v3 = v2[p] or {}
		v2[p] = v3
		local v4

		if p3 then
			v4 = v3[p3]
		end

		if v4 and v4.isKnownInTime ~= nil then
			return v4.isKnownInTime
		end

		local v5 = false
		object:dispatch(CheckMomentsEligibility(p)):andThen(function()
			v5 = true
		end)

		if v4 == nil then
			local v6 = {
				deadline = os.clock() + p2
			}

			if p3 then
				v4 = v6

				for k, v7 in v3 do
					if os.clock() - v7.deadline > Constants.CaptureSaveTimeout then
						v3[k] = nil
					end
				end

				v3[p3] = v6
			else
				v4 = v6
			end
		end

		assert(v4, "wait is set above")

		while v4.isKnownInTime == nil and not v5 and os.clock() < v4.deadline do
			task.wait()
		end

		if v4.isKnownInTime == nil then
			v4.isKnownInTime = type(object:getState()[Constants.RoduxKey].MomentsEligibility.byUniverseId[p]) == "boolean"
		end

		return v4.isKnownInTime == true
	end
end
