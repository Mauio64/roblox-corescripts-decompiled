local ShouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local GetFFlagDevConsoleVoiceDebugRoleSwitcher = require(script.Parent.Parent.GetFFlagDevConsoleVoiceDebugRoleSwitcher)

local v = {
	player = { "player" },
	creator = { "player", "creator" },
	builder = { "player", "creator", "builder" }
}

local function permittedRoles(value: string?)
	if GetFFlagDevConsoleVoiceDebugRoleSwitcher() then
		return v[value or "builder"] or { "player" }
	end

	return {}
end

local function isPermitted(p: string?, p2: string?): boolean -- 1 equivalent call inferred from this helper
	if not GetFFlagDevConsoleVoiceDebugRoleSwitcher() then
		return false
	end

	return p2 ~= nil and table.find(permittedRoles(p), p2) ~= nil
end

local VoiceDebugViewerRole = {}
VoiceDebugViewerRole.Player = "player"
VoiceDebugViewerRole.Creator = "creator"
VoiceDebugViewerRole.Builder = "builder"

function VoiceDebugViewerRole.isRoleView(p: string?): boolean
	if ShouldShowVoiceDebugRoleViews() then
		return p == "player" or p == "creator"
	end

	return false
end

function VoiceDebugViewerRole.resolveTabRole(value: string?)
	if ShouldShowVoiceDebugRoleViews() then
		return value or "builder"
	end

	return "builder"
end

VoiceDebugViewerRole.permittedRoles = permittedRoles
VoiceDebugViewerRole.isPermitted = isPermitted

function VoiceDebugViewerRole.resolveViewerRole(p: string?, p2: string?)
	if not GetFFlagDevConsoleVoiceDebugRoleSwitcher() then
		return nil
	end

	if isPermitted(p, p2) then -- inferred equivalent call
		return p2
	end

	return p
end

return VoiceDebugViewerRole
