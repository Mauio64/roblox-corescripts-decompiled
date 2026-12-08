function LUAUWEAVE_MODULE_GLOBALS_bsy_getIconSrc(p2, p3)
	return "rbxasset://textures/ui/VoiceChat/" .. (p3 and p3 .. "/" or "") .. p2 .. ".png"
end

return function(p2, p3, p4)
	if p2 ~= "Unmuted" then
		return LUAUWEAVE_MODULE_GLOBALS_bsy_getIconSrc(p2, p3)
	end

	local v5 = math.floor(0.5 + 5 * (p4 or math.random())) * 20
	return p4 and LUAUWEAVE_MODULE_GLOBALS_bsy_getIconSrc("Unmuted" .. tostring(v5), p3)
		or LUAUWEAVE_MODULE_GLOBALS_bsy_getIconSrc("Blank", p3)
end
