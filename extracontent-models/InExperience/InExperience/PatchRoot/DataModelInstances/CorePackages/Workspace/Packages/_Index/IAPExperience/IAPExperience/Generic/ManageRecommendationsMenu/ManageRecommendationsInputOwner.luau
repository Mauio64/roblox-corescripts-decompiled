local parent = script:FindFirstAncestor("IAPExperience").Parent

local Signals = require(parent.Signals)

local signal, v = Signals.createSignal(nil)
local signal2, v2 = Signals.createSignal(false)
local ManageRecommendationsInputOwner = {}

function ManageRecommendationsInputOwner.setTrigger(p)
	v(p)
end

function ManageRecommendationsInputOwner.setActive(flag: boolean)
	v2(flag)
end

function ManageRecommendationsInputOwner.reset()
	v(nil)
	v2(false)
end

function ManageRecommendationsInputOwner.isOpen()
	return signal2(false)
end

function ManageRecommendationsInputOwner.ownsInput(instance)
	if signal2(false) then
		return true
	end

	local v3 = signal(false)

	return v3 ~= nil and instance ~= nil and (instance == v3 or instance:IsDescendantOf(v3))
end

return ManageRecommendationsInputOwner
