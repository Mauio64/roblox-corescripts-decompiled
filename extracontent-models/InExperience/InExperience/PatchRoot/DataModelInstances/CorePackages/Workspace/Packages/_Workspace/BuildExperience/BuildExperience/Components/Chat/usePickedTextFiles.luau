local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local React = require(parent.React)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization

require(BuildExperience.Chat.chatTypes)
local pickedTextFileAttachment = require(BuildExperience.Chat.pickedTextFileAttachment)
local getRemainingResourceAttachments = require(BuildExperience.Chat.getRemainingResourceAttachments)
local getFilePickerService = require(BuildExperience.FilePicker.getFilePickerService)
local isUnknownMimeType = require(BuildExperience.FilePicker.isUnknownMimeType)
local readTextFileAsync = require(BuildExperience.FilePicker.readTextFileAsync)

local FIntBuildChatTextAttachmentMaxUtf16CodeUnits = require(BuildExperience.Flags.FIntBuildChatTextAttachmentMaxUtf16CodeUnits)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local useLocalizedFileSize = require(BuildExperience.utils.useLocalizedFileSize)

local extensions = { "txt", "md" }
local mimeTypes = { "text/plain", "text/markdown" }

local v = { NotText = "NotSupported", Empty = "NotSupported", TooLarge = "TooLarge" }

local v2 = {
	NotSupported = LocalizationStrings.CHAT_ATTACHMENT_FILE_TYPES_NOT_SUPPORTED,
	TooLarge = LocalizationStrings.CHAT_ATTACHMENT_FILES_EXCEED_SIZE_LIMIT,
	LoadFailed = LocalizationStrings.CHAT_ATTACHMENTS_LOAD_FAILED
}

local function createPickerOptions(remainingResourceAttachments: number?) -- 2 equivalent calls inferred from this helper
	return {
		Source = "Files",
		Extensions = extensions,
		MimeTypes = mimeTypes,
		MaxCount = remainingResourceAttachments
	}
end

local function usePickedTextFiles(p)
	local state, setState = React.useState({})
	local v3 = React.useMemo(getFilePickerService, {})
	local v4 = React.useMemo(function()
		return v3 ~= nil and v3:IsSupported(createPickerOptions(nil)) -- inferred equivalent call
	end, { v3 })

	local ref = React.useRef(p.onAddResourceAttachment)
	ref.current = p.onAddResourceAttachment

	local ref2 = React.useRef({})
	local ref3 = React.useRef(0)
	local ref4 = React.useRef(false)

	React.useEffect(function()
		return function()
			ref4.current = true

			for _, v5 in ref2.current do
				v5:Destroy()
			end

			table.clear(ref2.current)
		end
	end, {})

	local function settlePendingAttachment(id: number, err) -- 3 equivalent calls inferred from this helper
		setState(function(items)
			local result = {}

			for _, item in items do
				if item.id == id then
					if err ~= nil then
						table.insert(result, {
							id = id,
							name = item.name,
							status = "Error",
							error = err
						})
					end
				else
					table.insert(result, item)
				end
			end

			return result
		end)
	end

	local function loadFile(id: number, instance)
		local v5 = readTextFileAsync(instance)

		if ref2.current[id] ~= instance then
			return
		end

		ref2.current[id] = nil
		local name = instance:GetName()
		local mimeType = instance:GetMimeType()
		instance:Destroy()

		local current = ref.current

		if v5.status == "Success" then
			if current == nil then
				settlePendingAttachment(id, "LoadFailed") -- inferred equivalent call
			else
				local v6 = isUnknownMimeType(mimeType) and "text/plain" or mimeType
				current(pickedTextFileAttachment.create(name, v5.text, v6))
				settlePendingAttachment(id) -- inferred equivalent call
			end
		else
			settlePendingAttachment(id, v[v5.status] or "LoadFailed") -- inferred equivalent call
		end
	end

	local remainingResourceAttachments = getRemainingResourceAttachments(p.resourceAttachments, #state)
	local v5 = remainingResourceAttachments > 0
	local state2, setState2 = React.useState(nil)
	React.useEffect(function()
		if v5 then
			setState2(nil)
		end
	end, { v5 })
	local dismissMaxFilesMessage = React.useCallback(function()
		setState2(nil)
	end, {})

	local fn = v3 ~= nil and v4 and p.onAddResourceAttachment ~= nil and function()
		if v5 then
			task.spawn(function()
				local filesAsync = v3:PickFilesAsync(createPickerOptions(remainingResourceAttachments)) -- inferred equivalent call

				if ref4.current then
					for _, file in filesAsync.Files do
						file:Destroy()
					end
				else
					local v6 = {}

					for _, file in filesAsync.Files do
						ref3.current += 1
						ref2.current[ref3.current] = file
						table.insert(v6, {
							id = ref3.current,
							name = file:GetName(),
							status = "Loading"
						})
					end

					if #v6 == 0 then
						return
					end

					setState(function(list)
						return table.move(v6, 1, #v6, #list + 1, table.clone(list))
					end)

					for _, v7 in v6 do
						task.spawn(loadFile, v7.id, ref2.current[v7.id])
					end
				end
			end)
		else
			setState2(function(value: number?)
				return (value or 0) + 1
			end)
		end
	end or nil

	local removePendingAttachment = React.useCallback(function(p2: number)
		local v6 = ref2.current[p2]

		if v6 ~= nil then
			ref2.current[p2] = nil
			v6:Destroy()
		end

		setState(function(items)
			local result = {}

			for _, item in items do
				if item.id ~= p2 then
					table.insert(result, item)
				end
			end

			return result
		end)
	end, {})
	local err = nil

	for _, v6 in state do
		if v6.status == "Error" then
			err = v6.error
		end
	end

	local size = useLocalizedFileSize(FIntBuildChatTextAttachmentMaxUtf16CodeUnits)

	local v6 = useLocalization({
		errorText = err ~= nil and {
			v2[err],
			size = size
		} or nil
	})

	if v5 then
		state2 = nil
	end

	return {
		pendingAttachments = state,
		pickFiles = fn,
		removePendingAttachment = removePendingAttachment,
		maxFilesMessageCount = state2,
		dismissMaxFilesMessage = dismissMaxFilesMessage,
		errorText = v6.errorText
	}
end

return usePickedTextFiles
