local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization").Hooks.useLocalization

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local pickedTextFileAttachment = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/pickedTextFileAttachment")
local getRemainingResourceAttachments = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/getRemainingResourceAttachments")
local getFilePickerService = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/FilePicker/getFilePickerService")
local isUnknownMimeType = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/FilePicker/isUnknownMimeType")
local readTextFileAsync = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/FilePicker/readTextFileAsync")

local FIntBuildChatTextAttachmentMaxUtf16CodeUnits = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FIntBuildChatTextAttachmentMaxUtf16CodeUnits")
local LocalizationStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/LocalizationStrings")
local useLocalizedFileSize = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/useLocalizedFileSize")

local v5 = { "txt", "md" }
local v6 = { "text/plain", "text/markdown" }

local v7 = { NotText = "NotSupported", Empty = "NotSupported", TooLarge = "TooLarge" }

local v8 = {
	NotSupported = LocalizationStrings.CHAT_ATTACHMENT_FILE_TYPES_NOT_SUPPORTED,
	TooLarge = LocalizationStrings.CHAT_ATTACHMENT_FILES_EXCEED_SIZE_LIMIT,
	LoadFailed = LocalizationStrings.CHAT_ATTACHMENTS_LOAD_FAILED
}

local function createPickerOptions(p2)
	return { Source = "Files", Extensions = v5, MimeTypes = v6, MaxCount = p2 }
end

local function usePickedTextFiles(p2)
	local state, setState = React.useState({})
	local v9 = React.useMemo(getFilePickerService, {})
	local v10 = React.useMemo(function()
		return v9 ~= nil
			and v9:IsSupported({
				Source = "Files",
				Extensions = v5,
				MimeTypes = v6,
				MaxCount = nil
			})
	end, { v9 })

	local ref = React.useRef(p2.onAddResourceAttachment)
	ref.current = p2.onAddResourceAttachment

	local ref2 = React.useRef({})
	local ref3 = React.useRef(0)
	local ref4 = React.useRef(false)

	React.useEffect(function()
		return function()
			ref4.current = true

			for k, v11 in ref2.current do
				v11:Destroy()
			end

			table.clear(ref2.current)
		end
	end, {})

	local function settlePendingAttachment(p3, p4)
		setState(function(items)
			local result = {}

			for k, item in items do
				if item.id == p3 then
					if p4 ~= nil then
						table.insert(result, {
							id = p3,
							name = item.name,
							status = "Error",
							error = p4
						})
					end
				else
					table.insert(result, item)
				end
			end

			return result
		end)
	end

	local function loadFile(p3, instance)
		local v11 = readTextFileAsync(instance)

		if ref2.current[p3] ~= instance then
			return
		end

		ref2.current[p3] = nil
		local name = instance:GetName()
		local mimeType = instance:GetMimeType()
		instance:Destroy()

		local current = ref.current

		if v11.status == "Success" then
			if current == nil then
				local v12 = "LoadFailed"
				setState(function(items)
					local result = {}

					for k, item in items do
						if item.id == p3 then
							if v12 ~= nil then
								table.insert(result, {
									id = p3,
									name = item.name,
									status = "Error",
									error = v12
								})
							end
						else
							table.insert(result, item)
						end
					end

					return result
				end)
			else
				local v12 = isUnknownMimeType(mimeType) and "text/plain" or mimeType
				current(pickedTextFileAttachment.create(name, v11.text, v12))
				local v13 = nil
				setState(function(items)
					local result = {}

					for k, item in items do
						if item.id == p3 then
							if v13 ~= nil then
								table.insert(result, {
									id = p3,
									name = item.name,
									status = "Error",
									error = v13
								})
							end
						else
							table.insert(result, item)
						end
					end

					return result
				end)
			end
		else
			local v12 = v7[v11.status] or "LoadFailed"
			setState(function(items)
				local result = {}

				for k, item in items do
					if item.id == p3 then
						if v12 ~= nil then
							table.insert(result, {
								id = p3,
								name = item.name,
								status = "Error",
								error = v12
							})
						end
					else
						table.insert(result, item)
					end
				end

				return result
			end)
		end
	end

	local v11 = getRemainingResourceAttachments(p2.resourceAttachments, #state)
	local v12 = v11 > 0
	local state2, setState2 = React.useState(nil)
	React.useEffect(function()
		if v12 then
			setState2(nil)
		end
	end, { v12 })
	local v13 = React.useCallback(function()
		setState2(nil)
	end, {})

	local fn = v9 ~= nil and v10 and p2.onAddResourceAttachment ~= nil and function()
		if v12 then
			task.spawn(function()
				local filesAsync = v9:PickFilesAsync({
					Source = "Files",
					Extensions = v5,
					MimeTypes = v6,
					MaxCount = v11
				})

				if ref4.current then
					for k, file in filesAsync.Files do
						file:Destroy()
					end
				else
					local v14 = {}

					for k, file in filesAsync.Files do
						ref3.current += 1
						ref2.current[ref3.current] = file
						table.insert(v14, {
							id = ref3.current,
							name = file:GetName(),
							status = "Loading"
						})
					end

					if #v14 == 0 then
						return
					end

					setState(function(list)
						return table.move(v14, 1, #v14, #list + 1, table.clone(list))
					end)

					for k, v15 in v14 do
						task.spawn(loadFile, v15.id, ref2.current[v15.id])
					end
				end
			end)
		else
			setState2(function(value)
				return (value or 0) + 1
			end)
		end
	end or nil

	local v14 = React.useCallback(function(p3)
		local v15 = ref2.current[p3]

		if v15 ~= nil then
			ref2.current[p3] = nil
			v15:Destroy()
		end

		setState(function(items)
			local result = {}

			for k, item in items do
				if item.id ~= p3 then
					table.insert(result, item)
				end
			end

			return result
		end)
	end, {})
	local err = nil

	for k, v15 in state do
		if v15.status == "Error" then
			err = v15.error
		end
	end

	local v15 = useLocalizedFileSize(FIntBuildChatTextAttachmentMaxUtf16CodeUnits)

	local v16 = useLocalization({
		errorText = err ~= nil and {
			v8[err],
			size = v15
		} or nil
	})

	if v12 then
		state2 = nil
	end

	return {
		pendingAttachments = state,
		pickFiles = fn,
		removePendingAttachment = v14,
		maxFilesMessageCount = state2,
		dismissMaxFilesMessage = v13,
		errorText = v16.errorText
	}
end

return usePickedTextFiles
