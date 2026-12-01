local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local CreatorAgentChat = require(parent.DataHydration.CreatorAgentChat)
local Signals = require(parent.Signals)

require(BuildExperience.Chat.chatTypes)
local FFlagBuildFTUXChipInfiniteScroll = require(BuildExperience.Flags.FFlagBuildFTUXChipInfiniteScroll)
local promptChipsStatus = require(script.Parent.promptChipsStatus)

local PROMPT_CHIPS_STATUS = promptChipsStatus.PROMPT_CHIPS_STATUS

local function createBuildPromptChipsStore(p)
	local v

	if p == nil or p.requestSuggestions == nil then
		v = CreatorAgentChat.requestBuildSuggestions
	else
		v = p.requestSuggestions
	end

	local signal, v2 = Signals.createSignal({})

	local signal2, v3 = Signals.createSignal(PROMPT_CHIPS_STATUS.Idle)

	local fn = nil
	local count = 0
	local v4 = nil

	local function cancel() -- 3 equivalent calls inferred from this helper
		count += 1

		if fn ~= nil then
			fn()
			fn = nil
		end
	end

	local function cacheContinuation(data, prompt: string)
		if data.cursor == nil then
			v4 = nil
			return
		end

		if data.seed ~= nil then
			v4 = {
				prompt = data.prompt or prompt,
				seed = data.seed,
				cursor = data.cursor
			}

			return
		end

		warn("Build suggestions response has a cursor without a seed")
		v4 = nil
	end

	local function startRequest(p2, callback, fn2): boolean
		cancel() -- inferred equivalent call
		local v5 = count

		if callback ~= nil then
			callback()
		end

		v3(PROMPT_CHIPS_STATUS.Loading)
		local v6 = v(p2)

		local v7 = false
		local effect = Signals.createEffect(function(p3)
			local state = v6.state(p3)

			if v7 or state.status == "pending" then
				return
			end

			v7 = true
			fn2(state.status == "succeeded", state.result)
		end)

		if v5 == count then
			fn = function()
				effect()
				v6.dispose()
			end
			return true
		end

		effect()
		v6.dispose()
		return false
	end

	local function requestChips(p2, callback, callback2)
		if FFlagBuildFTUXChipInfiniteScroll then
			local v5 = { prompt = p2.prompt, selectedChip = 0 }
			local selectedChip

			if p2.selectedChip ~= nil then
				selectedChip = p2.selectedChip.value
			end

			v5.selectedChip = selectedChip
			startRequest(v5, function()
				v4 = nil
				v2({})
			end, function(p3, p4)
				if p3 and p4 ~= nil then
					cacheContinuation(p4, p2.prompt)
					v2(p4.chips)
					v3(PROMPT_CHIPS_STATUS.Succeeded)

					if p4.prompt ~= nil and callback ~= nil then
						callback(p4.prompt)
					end

					if callback2 ~= nil then
						callback2(true)
					end
				else
					v2({})
					v3(PROMPT_CHIPS_STATUS.Failed)

					if callback2 ~= nil then
						callback2(false)
					end
				end
			end)
		else
			cancel() -- inferred equivalent call
			local v5 = count
			v3(PROMPT_CHIPS_STATUS.Loading)

			local v6 = { prompt = p2.prompt, selectedChip = 0 }
			local selectedChip

			if p2.selectedChip ~= nil then
				selectedChip = p2.selectedChip.value
			end

			v6.selectedChip = selectedChip
			local v7 = v(v6)

			local v8 = false
			local effect = Signals.createEffect(function(p3)
				local state = v7.state(p3)

				if v8 or state.status == "pending" then
					return
				end

				v8 = true

				local result = state.result

				if state.status == "succeeded" and result ~= nil then
					v2(result.chips)
					v3(PROMPT_CHIPS_STATUS.Succeeded)

					if result.prompt ~= nil and callback ~= nil then
						callback(result.prompt)
					end

					if callback2 ~= nil then
						callback2(true)
					end
				else
					v2({})
					v3(PROMPT_CHIPS_STATUS.Failed)

					if callback2 ~= nil then
						callback2(false)
					end
				end
			end)

			if v5 == count then
				fn = function()
					effect()
					v7.dispose()
				end

				return
			end

			effect()
			v7.dispose()
		end
	end

	local function requestNextPage(callback)
		if v4 == nil or signal2() == PROMPT_CHIPS_STATUS.Loading then
			return false
		end

		local v5 = v4
		return startRequest({ prompt = v5.prompt, seed = v5.seed, cursor = v5.cursor }, nil, function(p2, p3)
			if p2 and p3 ~= nil then
				local clone = table.clone(signal())

				for _, chip in p3.chips do
					table.insert(clone, chip)
				end

				cacheContinuation(p3, v5.prompt)
				v2(clone)
			end

			v3(PROMPT_CHIPS_STATUS.Succeeded)

			if callback ~= nil then
				callback(p2 and p3 ~= nil)
			end
		end)
	end

	local function reset()
		cancel() -- inferred equivalent call

		if FFlagBuildFTUXChipInfiniteScroll then
			v4 = nil
		end

		v2({})
		v3(PROMPT_CHIPS_STATUS.Idle)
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
