local parent = script:FindFirstAncestor("BugReporting").Parent

local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)

local function createInExpBugReportStore()
	local signal, v = Signals.createSignal(nil)

	local signal2, v2 = Signals.createSignal(nil)
	local count = 0

	local function close() -- 1 equivalent call inferred from this helper
		v(nil)
	end

	local function dismissResult() -- 1 equivalent call inferred from this helper
		v2(nil)
	end

	return {
		open = function()
			count += 1
			v2(nil)
			v(count)
		end,
		close = close,
		showResult = function(flag: boolean)
			v2(flag and "succeeded" or "failed")
		end,
		dismissResult = dismissResult,
		getReportId = signal,
		useReportId = function()
			return SignalsReact.useSignalState(signal)
		end,
		getResult = signal2,
		useResult = function()
			return (SignalsReact.useSignalState(signal2))
		end,
		reset = function()
			close() -- inferred equivalent call
			dismissResult() -- inferred equivalent call
		end
	}
end

return createInExpBugReportStore
