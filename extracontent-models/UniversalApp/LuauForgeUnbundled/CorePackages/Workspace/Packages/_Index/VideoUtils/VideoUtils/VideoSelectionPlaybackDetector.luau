local React = require("@game/CorePackages/Workspace/Packages/_Workspace/VideoUtils/React")

local videoEndReason = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/Analytics/Enums").VideoEndReason
local VideoPlaybackCoordinator = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/VideoPlaybackCoordinator")

local fFlagPromptsVideoSheetSupport = require("@game/CorePackages/Workspace/Packages/_Workspace/VideoUtils/SharedFlags").FFlagPromptsVideoSheetSupport

local function VideoSelectionPlaybackDetector(data): nil
	React.useEffect(function()
		if data.isSelected then
			if not (fFlagPromptsVideoSheetSupport and VideoPlaybackCoordinator.isExclusiveHeld()) then
				data.requestVideoPlayback(false)
			end
		else
			data.cancelVideoPlayback(videoEndReason.Unselected)
		end
	end, { data.isSelected, data.requestVideoPlayback, data.cancelVideoPlayback })

	if fFlagPromptsVideoSheetSupport then
		React.useEffect(function()
			if not data.isSelected then
				return nil
			end

			local exclusiveHoldChangedConnection = VideoPlaybackCoordinator.exclusiveHoldChanged:connect(function(p2)
				if not p2 then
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
