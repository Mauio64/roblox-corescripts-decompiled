local CreatorAgentChat = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration/CreatorAgentChat")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Signals")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local FFlagBuildFTUXChipInfiniteScroll = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildFTUXChipInfiniteScroll")
local PROMPT_CHIPS_STATUS = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetBuildPromptChipsStore/promptChipsStatus").PROMPT_CHIPS_STATUS

local function createBuildPromptChipsStore(p2)
	local v5

	if p2 == nil or p2.requestSuggestions == nil then
		v5 = CreatorAgentChat.requestBuildSuggestions
	else
		v5 = p2.requestSuggestions
	end

	local signal, v6 = Signals.createSignal({})

	local signal2, v7 = Signals.createSignal(PROMPT_CHIPS_STATUS.Idle)

	local fn = nil
	local count = 0
	local v8 = nil

	local function cancel()
		count += 1

		if fn ~= nil then
			fn()
			fn = nil
		end
	end

	local function cacheContinuation(data, prompt)
		if data.cursor == nil then
			v8 = nil
			return
		end

		if data.seed ~= nil then
			v8 = {
				prompt = data.prompt or prompt,
				seed = data.seed,
				cursor = data.cursor
			}

			return
		end

		warn("Build suggestions response has a cursor without a seed")
		v8 = nil
	end

	local function startRequest(p3, callback, fn2): boolean
		count += 1

		if fn ~= nil then
			fn()
			fn = nil
		end

		local v9 = count

		if callback ~= nil then
			callback()
		end

		v7(PROMPT_CHIPS_STATUS.Loading)
		local v10 = v5(p3)

		local v11 = false
		local effect = Signals.createEffect(function(p4)
			local state = v10.state(p4)

			if v11 or state.status == "pending" then
				return
			end

			v11 = true
			fn2(state.status == "succeeded", state.result)
		end)

		if v9 == count then
			fn = function()
				effect()
				v10.dispose()
			end
			return true
		end

		effect()
		v10.dispose()
		return false
	end

	local function requestChips(p3, callback, callback2)
		if FFlagBuildFTUXChipInfiniteScroll then
			local v10 = { prompt = p3.prompt, selectedChip = 0 }
			local v11 = if p3.selectedChip ~= nil then p3.selectedChip.value else nil
			v10.selectedChip = v11
			startRequest(v10, function()
				v8 = nil
				v6({})
			end, function(p4, p5)
				if p4 and p5 ~= nil then
					cacheContinuation(p5, p3.prompt)
					v6(p5.chips)
					v7(PROMPT_CHIPS_STATUS.Succeeded)

					if p5.prompt ~= nil and callback ~= nil then
						callback(p5.prompt)
					end

					if callback2 ~= nil then
						callback2(true)
					end
				else
					v6({})
					v7(PROMPT_CHIPS_STATUS.Failed)

					if callback2 ~= nil then
						callback2(false)
					end
				end
			end)
		else
			count += 1

			if fn ~= nil then
				fn()
				fn = nil
			end

			local v9 = count
			v7(PROMPT_CHIPS_STATUS.Loading)

			local v11 = { prompt = p3.prompt, selectedChip = 0 }
			local v12 = if p3.selectedChip ~= nil then p3.selectedChip.value else nil
			v11.selectedChip = v12
			local v13 = v5(v11)

			local v14 = false
			local effect = Signals.createEffect(function(p4)
				local state = v13.state(p4)

				if v14 or state.status == "pending" then
					return
				end

				v14 = true

				local result = state.result

				if state.status == "succeeded" and result ~= nil then
					v6(result.chips)
					v7(PROMPT_CHIPS_STATUS.Succeeded)

					if result.prompt ~= nil and callback ~= nil then
						callback(result.prompt)
					end

					if callback2 ~= nil then
						callback2(true)
					end
				else
					v6({})
					v7(PROMPT_CHIPS_STATUS.Failed)

					if callback2 ~= nil then
						callback2(false)
					end
				end
			end)

			if v9 == count then
				fn = function()
					effect()
					v13.dispose()
				end

				return
			end

			effect()
			v13.dispose()
		end
	end

	local function requestNextPage(callback)
		if v8 == nil or signal2() == PROMPT_CHIPS_STATUS.Loading then
			return false
		end

		local v9 = v8
		return startRequest(
			{ prompt = v9.prompt, seed = v9.seed, cursor = v9.cursor },
			nil,
			function(p3, p4)
				if p3 and p4 ~= nil then
					local clone = table.clone(signal())

					for k, chip in p4.chips do
						table.insert(clone, chip)
					end

					cacheContinuation(p4, v9.prompt)
					v6(clone)
				end

				v7(PROMPT_CHIPS_STATUS.Succeeded)

				if callback ~= nil then
					callback(p3 and p4 ~= nil)
				end
			end
		)
	end

	local function reset()
		count += 1

		if fn ~= nil then
			fn()
			fn = nil
		end

		if FFlagBuildFTUXChipInfiniteScroll then
			v8 = nil
		end

		v6({})
		v7(PROMPT_CHIPS_STATUS.Idle)
	end

	return {
		getChips = signal,
		getStatus = signal2,
		requestChips = requestChips,
		requestNextPage = requestNextPage,
		reset = reset
	}
end

return createBuildPromptChipsStore
