local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local Localization = require(parent.Localization)
local React = require(parent.React)

local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local SharedFlags = require(parent.SharedFlags)
local FFlagBuildExperienceInGameShellComposer = SharedFlags.FFlagBuildExperienceInGameShellComposer

local useLocalization = Localization.Hooks.useLocalization

local function useCaptureToChat(callback, callback2)
	local state, setState = React.useState(nil)
	local v = useLocalization({ addImages = LocalizationStrings.CHAT_CAPTURE_GALLERY_TITLE })

	local onCaptureActivated = React.useCallback(function()
		callback2({
			toastAction = {
				text = v.addImages,
				onActivated = function(p)
					setState(p)
					callback()
				end
			}
		})
	end, { callback, callback2, v.addImages })
	local onCaptureAttached = React.useCallback(function()
		setState(nil)
	end, {})

	if callback2 == nil then
		onCaptureActivated = nil
	end

	local v2 = {
		captureToAttach = state,
		onCaptureActivated = onCaptureActivated,
		onCaptureAttached = onCaptureAttached
	}

	if FFlagBuildExperienceInGameShellComposer then
		local onAutoAttachCaptureActivated = React.useCallback(function()
			callback2({
				toastAction = { text = v.addImages, onActivated = setState, autoActivate = true }
			})
		end, { callback2, v.addImages })

		if callback2 ~= nil then
			v2.onAutoAttachCaptureActivated = onAutoAttachCaptureActivated
		end
	end

	return v2
end

return useCaptureToChat
