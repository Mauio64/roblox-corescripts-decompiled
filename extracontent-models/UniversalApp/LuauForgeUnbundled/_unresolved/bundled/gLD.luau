local authModalShown = require("@luauforge/bundled/fOK").Events.authModalShown

return function(p2, p3, p4)
	authModalShown(p3, p4)
end
