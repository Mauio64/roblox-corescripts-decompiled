local parent = script:FindFirstAncestor("Moments").Parent

require(parent.MomentsTypes)
local SharedFlags = require(parent.SharedFlags)
local Signals = require(parent.Signals)

local function createPostStatusCardStore()
	local signal, v = Signals.createSignal({})
	local v2 = {}
	local v3 = {}
	local set = {}
	local set2 = {}
	local idSet = {}
	local idSet2 = {}
	local set3 = {}
	local v4 = nil

	local function forgetCardFields(p: string) -- 2 equivalent calls inferred from this helper
		if v4 ~= nil then
			v4[p] = nil
		end
	end

	local function add(p)
		if idSet[p.id] then
			return
		end

		idSet[p.id] = true

		if SharedFlags.FFlagMomentsPostFeedbackM2 then
			forgetCardFields(p.id) -- inferred equivalent call
		end

		if p.cardType == "Live" then
			idSet2[p.id] = true
		end

		v2[p.id] = nil
		v3[p.id] = nil
		local clone = table.clone(signal(false))
		table.insert(clone, 1, p)
		v(clone)
	end

	return {
		getCards = signal,
		add = add,
		markUploading = function(p: string)
			if not idSet[p] then
				v3[p] = true
			end
		end,
		isUploading = function(p: string): boolean
			return v3[p] == true
		end,
		awaitLiveCard = function(p: string)
			v3[p] = nil

			if not idSet[p] then
				v2[p] = true
			end
		end,
		isAwaitingLiveCard = function(p: string): boolean
			return v2[p] == true
		end,
		setCardFields = function(p)
			local v5 = v4 or {}
			v5[p.id] = p
			v4 = v5
		end,
		getCardFields = function(p: string)
			if v4 == nil then
				return nil
			end

			return v4[p]
		end,
		markToastHiddenFor = function(p: string)
			set[p] = true
		end,
		hadToastHidden = function(p: string): boolean
			return set[p] == true
		end,
		markToastProbablySpentFor = function(p: string)
			set2[p] = true
		end,
		hadToastProbablySpent = function(p: string): boolean
			return set2[p] == true
		end,
		stopAwaitingLiveCard = function(p: string, p2)
			v3[p] = nil

			if SharedFlags.FFlagMomentsPostFeedbackM2 then
				forgetCardFields(p) -- inferred equivalent call
			end

			if not v2[p] then
				return
			end

			v2[p] = nil

			if p2 ~= nil and set[p] then
				add(p2)
			end
		end,
		dismiss = function(p: string)
			local v5 = {}

			for _, v6 in signal(false) do
				if v6.id ~= p then
					table.insert(v5, v6)
				end
			end

			v(v5)
		end,
		hasHadLiveCard = function(p: string): boolean
			return idSet2[p] == true
		end,
		hasHadCard = function(p: string): boolean
			return idSet[p] == true
		end,
		markShown = function(p: string): boolean
			if set3[p] then
				return false
			end

			set3[p] = true
			return true
		end,
		reset = function()
			v2 = {}
			v3 = {}
			set = {}
			set2 = {}
			idSet = {}
			idSet2 = {}
			set3 = {}
			v4 = nil
			v({})
		end
	}
end

return createPostStatusCardStore
