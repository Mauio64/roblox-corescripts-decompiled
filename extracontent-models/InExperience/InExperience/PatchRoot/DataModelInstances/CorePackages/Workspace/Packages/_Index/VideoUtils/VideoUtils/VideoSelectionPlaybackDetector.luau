local VideoUtils = script:FindFirstAncestor("VideoUtils")
local parent = VideoUtils.Parent

local React = require(parent.React)

local Enums = require(VideoUtils.Analytics.Enums)
local VideoEndReason = Enums.VideoEndReason
local VideoPlaybackCoordinator = require(VideoUtils.VideoPlaybackCoordinator)

local SharedFlags = require(parent.SharedFlags)
local FFlagPromptsVideoSheetSupport = SharedFlags.FFlagPromptsVideoSheetSupport

local function VideoSelectionPlaybackDetector(data): nil
	React.useEffect(function()
		if data.isSelected then
			if not (FFlagPromptsVideoSheetSupport and VideoPlaybackCoordinator.isExclusiveHeld()) then
				data.requestVideoPlayback(false)
			end
		else
			data.cancelVideoPlayback(VideoEndReason.Unselected)
		end
	end, { data.isSelected, data.requestVideoPlayback, data.cancelVideoPlayback })

	if FFlagPromptsVideoSheetSupport then
		React.useEffect(function()
			if not data.isSelected then
				return nil
			end

			local exclusiveHoldChangedConnection = VideoPlaybackCoordinator.exclusiveHoldChanged:connect(function(flag: boolean)
				if not flag then
					data.requestVideoPlayback(false)
				end
			end)

			return function()
				exclusiveHoldChangedConnection:disconnect()
			end
		end, { data.isSelected, data.requestVideoPlayback })
	end

	return nil
end

return VideoSelectionPlaybackDetector
