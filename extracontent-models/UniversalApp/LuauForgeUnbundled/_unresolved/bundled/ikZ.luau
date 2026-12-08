local module = require("@luauforge/bundled/ila")
return {
	createImageLoadObserver = require("@luauforge/bundled/ilb"),
	isContentImageUri = require("@luauforge/bundled/ild"),
	ImageLoadObserverVisualizer = require("@luauforge/bundled/ilg"),
	OBSERVED_IMAGE_TAG = module.OBSERVED_IMAGE_TAG
}
