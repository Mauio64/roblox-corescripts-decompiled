local TrackerMode = Enum.TrackerMode

local function getTrackerMessageText(p, p2, data)
	local _controlMessageMotion = data.controlMessageMotion
	local _controlMessageOff = data.controlMessageOff
	local status, text

	if p == TrackerMode.None then
		status = data.controlMessageOff

		if p2 == TrackerMode.Audio then
			text = data.controlMessageSound
		else
			text = data.controlMessageMotion
		end
	else
		status = data.controlMessageOn

		if p == TrackerMode.AudioVideo or p == TrackerMode.Video then
			text = data.controlMessageMotion
		else
			text = data.controlMessageSound
		end
	end

	return { text = text, status = status }
end

return getTrackerMessageText
