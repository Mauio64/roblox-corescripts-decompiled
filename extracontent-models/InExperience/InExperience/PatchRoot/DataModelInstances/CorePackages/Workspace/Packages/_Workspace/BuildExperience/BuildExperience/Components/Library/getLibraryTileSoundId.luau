require(script.Parent.LibraryTypes)

local function getLibraryTileSoundId(p)
	if p.kind == "Sound" and p.soundId ~= nil and p.soundId ~= "" then
		return p.soundId
	end

	return nil
end

return getLibraryTileSoundId
