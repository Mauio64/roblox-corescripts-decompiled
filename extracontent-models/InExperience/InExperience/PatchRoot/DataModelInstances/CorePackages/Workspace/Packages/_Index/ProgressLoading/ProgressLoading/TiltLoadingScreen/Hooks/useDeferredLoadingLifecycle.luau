local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local parent = ProgressLoading.Parent

local React = require(parent.React)
local RunService = game:GetService("RunService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local LoadingScreenMilestones = require(ProgressLoading.LoadingScreenMilestones.LoadingScreenMilestones)
local Constants = require(ProgressLoading.LoadingScreenMilestones.Constants)
local SharedFlags = require(parent.SharedFlags)
local FFlagLoadingScreenMilestones = SharedFlags.FFlagLoadingScreenMilestones

local function useDeferredLoadingLifecycle(flag: boolean, instance, current, current2: number?)
	local state, setState = React.useState(nil)
	local ref = React.useRef(nil)
	local ref2 = React.useRef(current)
	ref2.current = current
	local ref3 = React.useRef(current2)
	ref3.current = current2
	local ref4 = React.useRef(false)
	local v = React.useCallback(function(flag2: boolean?, flag3: boolean?)
		if ref4.current then
			return
		end

		ref4.current = true

		if ref.current then
			ref.current.abort(Constants.AbortReason.Cancelled)
		end

		if ref2.current then
			ref2.current(flag2, flag3)
		end
	end, {})

	React.useEffect(function()
		if not flag then
			return
		end

		RunService:SetRobloxGuiFocused(true)

		local connections = {}
		local onLoadingStateChanged
		local current3

		if FFlagLoadingScreenMilestones then
			current3 = LoadingScreenMilestones.start({
				page = Constants.Page.TiltLoadingScreen,
				host = Constants.Host.DeferredJoin,
				destinationUniverseId = ref3.current,
				holdEnabled = false,
				reducedMotion = UserGameSettings.ReducedMotion
			})

			ref.current = current3
			setState(current3)

			if current3 then
				current3.record(Constants.Milestone.ScreenVisible)
			end

			if current3 and instance then
				onLoadingStateChanged = function()
					if ref4.current then
						return
					end

					local prefetchDownloadStatus = instance:GetPrefetchDownloadStatus()

					if
						prefetchDownloadStatus == Enum.PrefetchDownloadStatus.InProgress
						or instance.PregameLoadingScreenOnly
					then
						return
					end

					if prefetchDownloadStatus ~= Enum.PrefetchDownloadStatus.Completed then
						current3.abort(Constants.AbortReason.Unmounted)

						return
					end

					current3.dismissRequested(Constants.DismissSource.NormalReady)
					current3.record(Constants.Milestone.DismissStarted)
					current3.record(Constants.Milestone.ScreenHidden)
					current3.complete()
				end

				table.insert(connections, instance.PrefetchDownloadStatusChanged:Connect(onLoadingStateChanged))
				table.insert(
					connections,
					instance:GetPropertyChangedSignal("PregameLoadingScreenOnly"):Connect(onLoadingStateChanged)
				)

				onLoadingStateChanged()
			end
		else
			current3 = nil
		end

		return function()
			for _, connection in connections do
				connection:Disconnect()
			end

			if current3 then
				if onLoadingStateChanged then
					onLoadingStateChanged()
				end

				current3.abort(Constants.AbortReason.Unmounted)
			end

			RunService:SetRobloxGuiFocused(false)
		end
	end, { flag, instance })

	return state, v
end

return useDeferredLoadingLifecycle
