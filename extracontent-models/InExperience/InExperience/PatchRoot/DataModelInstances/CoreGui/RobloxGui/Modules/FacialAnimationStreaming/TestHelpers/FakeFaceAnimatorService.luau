local createFakeSignal = require(script.Parent.createFakeSignal)

local FakeFaceAnimatorService = {}
FakeFaceAnimatorService.__index = FakeFaceAnimatorService

function FakeFaceAnimatorService.new()
	return (setmetatable(
		{ VideoAnimationEnabled = false, AudioAnimationEnabled = false, _signals = {} },
		FakeFaceAnimatorService
	))
end

function FakeFaceAnimatorService:GetPropertyChangedSignal(p)
	if not self._signals[p] then
		self._signals[p] = createFakeSignal()
	end

	return self._signals[p]
end

function FakeFaceAnimatorService:set(p, p2)
	if self[p] == p2 then
		return
	end

	self[p] = p2
	local signal = self._signals[p]

	if signal then
		signal:Fire()
	end
end

function FakeFaceAnimatorService:getListenerCount(p)
	local signal = self._signals[p]

	if signal then
		return (signal:getListenerCount())
	end

	return 0
end

return FakeFaceAnimatorService
