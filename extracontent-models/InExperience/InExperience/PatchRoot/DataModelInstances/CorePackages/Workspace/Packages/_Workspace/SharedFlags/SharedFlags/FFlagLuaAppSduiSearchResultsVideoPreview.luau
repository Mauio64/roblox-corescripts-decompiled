local v = game:DefineFastFlag("LuaAppSduiSearchResultsVideoPreview", false)

if v then
	local FFlagLuaAppVideoAutoplayFeedElection = require(script.Parent.FFlagLuaAppVideoAutoplayFeedElection)
	return FFlagLuaAppVideoAutoplayFeedElection and require(script.Parent.FFlagLuaAppVideoAutoplayPause)
end

return v
