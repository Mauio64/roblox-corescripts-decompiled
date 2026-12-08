function LUAUWEAVE_MODULE_GLOBALS_bls_isCreatorStoreAssetType(value): boolean
	if value == nil or type(value) ~= "string" then
		return false
	end

	for k, v5 in {
		"Model",
		"Plugin",
		"Audio",
		"Decal",
		"FontFamily",
		"MeshPart",
		"Video"
	} do
		if value == v5 then
			return true
		end
	end

	return false
end

return LUAUWEAVE_MODULE_GLOBALS_bls_isCreatorStoreAssetType
