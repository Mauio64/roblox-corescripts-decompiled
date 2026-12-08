local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Signals")

local FFlagMomentsLinkCopiedOnce = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsLinkCopiedOnce")

local createSignal = Signals.createSignal

local function fn(p2): boolean
	return false
end

local function createToastStore()
	local count = 0
	local signal, v5 = createSignal({})

	local v6 = fn
	local v7

	if FFlagMomentsLinkCopiedOnce then
		local v8
		v6, v8 = createSignal(false)
		v7 = { pending = {}, setHasPending = v8 }
	else
		v7 = nil
	end

	local function addEntry(entry)
		local v8 = signal(false)

		if #v8 >= 4 then
			local v9 = {}

			for i = #v8 - 4 + 2, #v8 do
				table.insert(v9, v8[i])
			end

			table.insert(v9, entry)
			v5(v9)
		else
			local clone = table.clone(v8)
			table.insert(clone, entry)
			v5(clone)
		end
	end

	local function triggerReplacingToast(p2, entry, replaceKey)
		local v8 = p2.pending[replaceKey]

		if v8 ~= nil then
			v8.entry = entry
			return entry.id
		end

		local v9 = signal(false)
		local v10 = {}

		for k, v11 in v9 do
			if v11.data.replaceKey ~= replaceKey then
				table.insert(v10, v11)
			end
		end

		if #v10 == #v9 then
			addEntry(entry)
			return entry.id
		end

		local v11 = math.max(0, require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SharedFlags").FIntMomentsLinkCopiedReplaceGapMs) / 1000
		local v12 = { entry = entry, thread = nil }
		v12.thread = task.delay(v11, function()
			p2.pending[replaceKey] = nil
			addEntry(v12.entry)
			p2.setHasPending(next(p2.pending) ~= nil)
		end)
		p2.pending[replaceKey] = v12

		p2.setHasPending(true)
		v5(v10)
		return entry.id
	end

	local function cancelPendingReplacement(p2, p3)
		for k, v8 in p2.pending do
			if v8.entry.id ~= p3 then
				continue
			end

			if v8.thread ~= nil then
				task.cancel(v8.thread)
			end

			p2.pending[k] = nil
			p2.setHasPending(next(p2.pending) ~= nil)
		end
	end

	local function triggerToast(p2)
		count += 1
		local v8 = { id = count, data = p2 }

		if FFlagMomentsLinkCopiedOnce and v7 ~= nil and p2.replaceKey ~= nil then
			return triggerReplacingToast(v7, v8, p2.replaceKey)
		end

		local v9 = signal(false)

		if #v9 >= 4 then
			local v10 = {}

			for i = #v9 - 4 + 2, #v9 do
				table.insert(v10, v9[i])
			end

			table.insert(v10, v8)
			v5(v10)
		else
			local clone = table.clone(v9)
			table.insert(clone, v8)
			v5(clone)
		end

		return v8.id
	end

	local function dismissToast(p2)
		if FFlagMomentsLinkCopiedOnce and v7 ~= nil then
			cancelPendingReplacement(v7, p2)
		end

		local v8 = signal(false)
		local v9 = {}

		for k, v10 in v8 do
			if v10.id ~= p2 then
				table.insert(v9, v10)
			end
		end

		v5(v9)
	end

	return {
		getToasts = signal,
		getHasPendingReplacement = v6,
		getToast = Signals.createComputed(function(p2)
			local v8 = signal(p2)

			if #v8 == 0 then
				return nil
			end

			return v8[#v8].data
		end),
		triggerToast = triggerToast,
		dismissToast = dismissToast
	}
end

return createToastStore
