local v = {
	ExitModalPage = true,
	LeaveGamePage = true,
	LeaveGameToHomePage = true,
	LeaveGameUpsellPage = true,
	ResetCharacter = true
}

return function(p: string?): boolean
	return p ~= nil and v[p] == true
end
