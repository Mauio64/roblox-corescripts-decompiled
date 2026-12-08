local parent = script:FindFirstAncestor("ProfilePlatform").Parent

local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local React = require(parent.React)

local function fill(items, p: number) -- 1 equivalent call inferred from this helper
	local result = {}

	for _, item in items do
		result[item] = p
	end

	return result
end

local function useRevealProgress(data)
	local runService = data.runService or RunService
	local isShown = data.isShown
	local isInstant = data.isInstant == true
	local staggerSeconds = data.staggerSeconds or 0
	local joined = table.concat(data.ids, "\0")

	local ref = React.useRef(nil)

	if ref.current == nil then
		local current = {}
		local v = isShown and isInstant and 1 or 0

		for _, id in data.ids do
			current[id] = v
		end

		ref.current = current
	end

	local progress, v = React.useBinding(ref.current)
	local state, setState = React.useState(function()
		if isShown then
			if not isInstant then
				return {}
			end

			local result = {}

			for _, id in data.ids do
				result[id] = 1
			end

			return result
		else
			local result = {}

			for _, id in data.ids do
				result[id] = 0
			end

			return result
		end
	end)

	React.useEffect(function()
		local v2 = joined == "" and {} or string.split(joined, "\0")
		local v3 = isShown and 1 or 0
		local current = ref.current
		local current2 = {}
		local v4 = {}
		local v5 = {}

		for k, id in v2 do
			local from = current[id] or 0

			if isInstant or from == v3 then
				current2[id] = v3
				v4[id] = v3
			else
				current2[id] = from

				table.insert(v5, {
					id = id,
					from = from,
					delay = not isShown and 0 or (k - 1) * staggerSeconds,
					duration = math.abs(v3 - from) * (isShown and 0.18 or 0.12)
				})
			end
		end

		ref.current = current2
		v(current2)
		setState(v4)

		if #v5 == 0 then
			return nil
		end

		local total = 0
		local renderSteppedConnection = nil
		renderSteppedConnection = runService.RenderStepped:Connect(function(dt: number)
			total += dt
			local clone = table.clone(ref.current)
			local flag = true

			for _, v6 in v5 do
				local v7 = math.clamp((total - v6.delay) / v6.duration, 0, 1)

				if v7 < 1 then
					flag = false
				end

				local value = TweenService:GetValue(v7, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
				clone[v6.id] = v6.from + (v3 - v6.from) * value
			end

			ref.current = clone
			v(clone)

			if flag then
				renderSteppedConnection:Disconnect()
				setState(fill(v2, v3)) -- inferred equivalent call
			end
		end)
		return function()
			renderSteppedConnection:Disconnect()
		end
	end, { joined, isShown, isInstant, staggerSeconds, runService })

	return { progress = progress, settled = state }
end

return useRevealProgress
