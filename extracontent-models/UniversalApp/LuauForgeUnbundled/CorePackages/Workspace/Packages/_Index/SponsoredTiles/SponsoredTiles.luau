local module = require("@game/CorePackages/Workspace/Packages/_Index/SponsoredTiles/SponsoredTiles/TwoByOneTile")
require("@game/CorePackages/Workspace/Packages/_Index/SponsoredTiles/SponsoredTiles/types")

return {
	WhyThisAdModal = require("@game/CorePackages/Workspace/Packages/_Index/SponsoredTiles/SponsoredTiles/WhyThisAdModal"),
	SponsoredUserCohort = require("@game/CorePackages/Workspace/Packages/_Index/SponsoredTiles/SponsoredTiles/Enums/SponsoredUserCohort"),
	OneByTwoTile = require("@game/CorePackages/Workspace/Packages/_Index/SponsoredTiles/SponsoredTiles/OneByTwoTile"),
	openAdClickoutUrl = require("@game/CorePackages/Workspace/Packages/_Index/SponsoredTiles/SponsoredTiles/openAdClickoutUrl"),
	TwoByOneTile = module,
	renderOneByTwoTile = require("@game/CorePackages/Workspace/Packages/_Index/SponsoredTiles/SponsoredTiles/renderOneByTwoTile"),
	renderTwoByOneTile = require("@game/CorePackages/Workspace/Packages/_Index/SponsoredTiles/SponsoredTiles/renderTwoByOneTile"),
	SponsoredFootnoteLabel = require("@game/CorePackages/Workspace/Packages/_Index/SponsoredTiles/SponsoredTiles/SponsoredFootnoteLabel")
}
