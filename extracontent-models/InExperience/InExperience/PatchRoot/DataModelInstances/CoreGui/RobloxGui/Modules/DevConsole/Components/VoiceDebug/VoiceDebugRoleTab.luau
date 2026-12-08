local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)

local Immutable = require(script.Parent.Parent.Parent.Immutable)

local MainViewVoiceDebug = require(script.Parent.MainViewVoiceDebug)

local GetFFlagDevConsoleVoiceDebugPlayerVisible = require(script.Parent.Parent.GetFFlagDevConsoleVoiceDebugPlayerVisible)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)

local function makeRoleTab(viewerRole) -- 2 equivalent calls inferred from this helper
	return function(p)
		if GetFFlagDevConsoleVoiceDebugPlayerVisible() then
			return Roact.createElement(MainViewVoiceDebug, Immutable.JoinDictionaries(p, {
				viewerRole = viewerRole
			}))
		end

		return nil
	end
end

return {
	Player = makeRoleTab(VoiceDebugViewerRole.Player), -- inferred equivalent call
	Creator = makeRoleTab(VoiceDebugViewerRole.Creator) -- inferred equivalent call
}
