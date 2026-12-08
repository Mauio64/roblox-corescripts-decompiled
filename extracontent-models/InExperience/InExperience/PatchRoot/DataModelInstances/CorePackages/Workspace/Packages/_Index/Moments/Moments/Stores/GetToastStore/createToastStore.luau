local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local Signals = require(parent.Signals)

local FFlagMomentsLinkCopiedOnce = require(Moments.Flags.FFlagMomentsLinkCopiedOnce)

local createSignal = Signals.createSignal

local function fn(_): boolean
	return false
end

local function createToastStore()
	local count = 0
	local signal, v = createSignal({})

	local getHasPendingReplacement = fn
	local v2

	if FFlagMomentsLinkCopiedOnce then
		local setHasPending
		getHasPendingReplacement, setHasPending = createSignal(false)
		v2 = { pending = {}, setHasPending = setHasPending }
	else
		v2 = nil
	end

	local function addEntry(entry)
		local v3 = signal(false)

		if #v3 >= 4 then
			local v4 = {}

			for i = #v3 - 4 + 2, #v3 do
				table.insert(v4, v3[i])
			end

			table.insert(v4, entry)
			v(v4)
		else
			local clone = table.clone(v3)
			table.insert(clone, entry)
			v(clone)
		end
	end

	local function triggerReplacingToast(p, entry, replaceKey: string)
		local v3 = p.pending[replaceKey]

		if v3 ~= nil then
			v3.entry = entry
			return entry.id
		end

		local v4 = signal(false)
		local v5 = {}

		for _, v6 in v4 do
			if v6.data.replaceKey ~= replaceKey then
				table.insert(v5, v6)
			end
		end

		if #v5 == #v4 then
			addEntry(entry)
			return entry.id
		end

		local SharedFlags = require(parent.SharedFlags)
		local v6 = math.max(0, SharedFlags.FIntMomentsLinkCopiedReplaceGapMs) / 1000
		local v7 = { entry = entry, thread = nil }
		v7.thread = task.delay(v6, function()
			p.pending[replaceKey] = nil
			addEntry(v7.entry)
			p.setHasPending(next(p.pending) ~= nil)
		end)
		p.pending[replaceKey] = v7

		p.setHasPending(true)
		v(v5)
		return entry.id
	end

	local function cancelPendingReplacement(p, p2: number)
		for k, v3 in p.pending do
			if v3.entry.id ~= p2 then
				continue
			end

			if v3.thread ~= nil then
				task.cancel(v3.thread)
			end

			p.pending[k] = nil
			p.setHasPending(next(p.pending) ~= nil)
		end
	end

	local function triggerToast(p)
		count += 1
		local entry = { id = count, data = p }

		if FFlagMomentsLinkCopiedOnce and v2 ~= nil and p.replaceKey ~= nil then
			return triggerReplacingToast(v2, entry, p.replaceKey)
		end

		local v3 = signal(false)

		if #v3 >= 4 then
			local v4 = {}

			for i = #v3 - 4 + 2, #v3 do
				table.insert(v4, v3[i])
			end

			table.insert(v4, entry)
			v(v4)
		else
			local clone = table.clone(v3)
			table.insert(clone, entry)
			v(clone)
		end

		return entry.id
	end

	local function dismissToast(p: number)
		if FFlagMomentsLinkCopiedOnce and v2 ~= nil then
			cancelPendingReplacement(v2, p)
		end

		local v3 = signal(false)
		local v4 = {}

		for _, v5 in v3 do
			if v5.id ~= p then
				table.insert(v4, v5)
			end
		end

		v(v4)
	end

	return {
		getToasts = signal,
		getHasPendingReplacement = getHasPendingReplacement,
		getToast = Signals.createComputed(function(p)
			local v3 = signal(p)

			if #v3 == 0 then
				return nil
			end

			return v3[#v3].data
		end),
		triggerToast = triggerToast,
		dismissToast = dismissToast
	}
end

return createToastStore
