local function getFilePickerService()
	if game:GetEngineFeature("FilePickerServiceEnabled") then
		return game:GetService("FilePickerService")
	end

	return nil
end

return getFilePickerService
