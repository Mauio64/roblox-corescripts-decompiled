local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

require(parent.Foundation)
local Signals = require(parent.Signals)
local createSignal = Signals.createSignal

local function createToastStore()
	local signal, v = createSignal(nil)
	local signal2, v2 = createSignal(nil)
	local count = 0

	local function dismiss(p: number) -- 1 equivalent call inferred from this helper
		if signal2(false) == p then
			v(nil)
			v2(nil)
		end
	end

	return {
		getToast = signal,
		getToastId = signal2,
		show = function(p)
			local v3 = signal(false)
			count += 1
			local v4 = count
			v(p)
			v2(v4)

			if v3 and v3.onDismiss then
				v3.onDismiss()
			end

			return v4
		end,
		dismiss = dismiss,
		expire = function(p: number)
			local v3 = signal(false)

			if signal2(false) ~= p or v3 == nil then
				return
			end

			dismiss(p) -- inferred equivalent call

			if v3.onDismiss then
				v3.onDismiss()
			end
		end
	}
end

return createToastStore
