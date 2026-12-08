local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/SignalsReact")

local function createInExpBugReportStore()
	local signal, v5 = Signals.createSignal(nil)

	local signal2, v6 = Signals.createSignal(nil)
	local count = 0

	return {
		open = function()
			count += 1
			v6(nil)
			v5(count)
		end,
		close = function()
			v5(nil)
		end,
		showResult = function(p2)
			v6(p2 and "succeeded" or "failed")
		end,
		dismissResult = function()
			v6(nil)
		end,
		getReportId = signal,
		useReportId = function()
			return SignalsReact.useSignalState(signal)
		end,
		getResult = signal2,
		useResult = function()
			return SignalsReact.useSignalState(signal2)
		end,
		reset = function()
			v5(nil)

			v6(nil)
		end
	}
end

return createInExpBugReportStore
