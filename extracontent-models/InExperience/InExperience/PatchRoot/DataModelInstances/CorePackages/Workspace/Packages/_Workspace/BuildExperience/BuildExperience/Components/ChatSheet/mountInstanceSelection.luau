local CoreGui = game:GetService("CoreGui")
local ExperienceStateCaptureService = game:GetService("ExperienceStateCaptureService")
local UserInputService = game:GetService("UserInputService")

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)
local ReactRoblox = require(parent.ReactRoblox)

local BuildExperienceCompositionStyleSheet = require(BuildExperience.Components.BuildExperienceCompositionStyleSheet)
local SharedFlags = require(parent.SharedFlags)
local FFlagBuildExperienceInGameShellComposer = SharedFlags.FFlagBuildExperienceInGameShellComposer
local InstanceSelectionShell = require(script.Parent.InstanceSelectionShell)

local function isTouchInput(): boolean
	return UserInputService.PreferredInput == Enum.PreferredInput.Touch
end

local function mountInstanceSelection()
	local experienceStateCaptureSelectionMode = Enum.ExperienceStateCaptureSelectionMode

	if experienceStateCaptureSelectionMode ~= nil then
		ExperienceStateCaptureService.SelectionMode = experienceStateCaptureSelectionMode.SafetyHighlightMode
	end

	if game:GetEngineFeature("ExperienceStateCaptureHiddenSelection") then
		ExperienceStateCaptureService.HiddenSelectionEnabled = true
	end

	local buildExperienceInstanceSelection = Instance.new("ScreenGui")
	buildExperienceInstanceSelection.Name = "BuildExperienceInstanceSelection"
	buildExperienceInstanceSelection.ClipToDeviceSafeArea = false
	buildExperienceInstanceSelection.DisplayOrder = 9
	buildExperienceInstanceSelection.IgnoreGuiInset = true
	buildExperienceInstanceSelection.ResetOnSpawn = false
	buildExperienceInstanceSelection.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
	buildExperienceInstanceSelection.ScreenInsets = Enum.ScreenInsets.None
	buildExperienceInstanceSelection.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	buildExperienceInstanceSelection.Parent = CoreGui

	local root = ReactRoblox.createRoot(buildExperienceInstanceSelection)
	local createElement = React.createElement
	local foundationProvider = Foundation.FoundationProvider
	local v = { colorMode = Foundation.Enums.ColorMode.Dark }
	local v2 = {
		CompositionStyleSheet = React.createElement(BuildExperienceCompositionStyleSheet),
		Shell = 0
	}
	local createElement2 = React.createElement
	local v3 = {
		itemSelected = ExperienceStateCaptureService.ItemSelectedInCaptureMode,
		isTouchInput = isTouchInput,
		touchStarted = 0,
		touchEnded = 0
	}
	local touchStarted

	if FFlagBuildExperienceInGameShellComposer then
		touchStarted = UserInputService.TouchStarted
	end

	v3.touchStarted = touchStarted
	local touchEnded

	if FFlagBuildExperienceInGameShellComposer then
		touchEnded = UserInputService.TouchEnded
	end

	v3.touchEnded = touchEnded
	v2.Shell = createElement2(InstanceSelectionShell, v3)
	root:render(createElement(foundationProvider, v, v2))

	return root
end

return mountInstanceSelection
