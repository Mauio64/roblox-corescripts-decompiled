local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local BuildModeLaunch = require(parent.BuildExperiencePlaytestLaunch.BuildModeLaunch)
local SharedFlags = require(parent.SharedFlags)
local FFlagBuildExperienceWorldJoystick = SharedFlags.FFlagBuildExperienceWorldJoystick
local GetLibraryStore = require(BuildExperience.Stores.GetLibraryStore)
local createTeamCreateFreeCamera = require(BuildExperience.createTeamCreateFreeCamera)
local createWorldTouchInput = require(BuildExperience.WorldTouchControls.createWorldTouchInput)
local mountChatSheet = require(BuildExperience.mountChatSheet)
local mountLibrary = require(BuildExperience.mountLibrary)
local mountWorldTouchControls = require(BuildExperience.mountWorldTouchControls)

local v = false
local v2 = false

local function mountTeamCreateViewer(p: number, p2)
	if not v then
		v = true
		BuildModeLaunch:applyViewerTheme()
		mountLibrary(nil, BuildModeLaunch:getChatSessionId(p))
	end

	if p2 == nil or v2 then
		return
	end

	v2 = true
	StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, false)
	local v3

	if FFlagBuildExperienceWorldJoystick then
		v3 = createWorldTouchInput()
	end

	local v4

	if v3 == nil then
		v4 = createTeamCreateFreeCamera(workspace.CurrentCamera, p2, GetLibraryStore())
	else
		v4 = createTeamCreateFreeCamera(workspace.CurrentCamera, p2, GetLibraryStore(), nil, nil, v3)
	end

	RunService.RenderStepped:Connect(v4.step)
	mountChatSheet()

	if v3 ~= nil then
		mountWorldTouchControls(v3)
	end
end

return mountTeamCreateViewer
