local module = require("@luauforge/bundled/dDh")

require("@luauforge/bundled/dDi")

return {
	Modules = {
		LuaApp = {
			Actions = {
				Games = {
					AddContentMetadata = require("@luauforge/bundled/dDT"),
					AddOmniRecommendations = require("@luauforge/bundled/dDU"),
					AppendGameSortsInGroup = require("@luauforge/bundled/dDV"),
					SetGameSortsInGroup = require("@luauforge/bundled/dDW"),
					SetOmniAutocompleteSorts = require("@luauforge/bundled/dDX"),
					SetOmniRecommendationsMetadataRequestStatus = require("@luauforge/bundled/dDY"),
					SetOmniRecommendationsRefreshTime = require("@luauforge/bundled/dDZ"),
					UpdateGameMedia = require("@luauforge/bundled/dEa")
				},
				AppendSearchInGames = require("@luauforge/bundled/dDD"),
				SetHomePageUpsellCardVariation = require("@luauforge/bundled/dEb"),
				SetSearchInGames = require("@luauforge/bundled/dDC"),
				SetSearchInGamesStatus = require("@luauforge/bundled/dDz"),
				AddTextSearchResults = require("@luauforge/bundled/dDR"),
				RemoveTextSearchResults = require("@luauforge/bundled/dEc")
			},
			Analytics = {
				Events = {
					Games = { GameDetailsEvents = require("@luauforge/bundled/dEd") }
				},
				Sessions = { OmniSearchSessionUtil = require("@luauforge/bundled/dEf") }
			},
			Common = {
				Experience = { getPlayButtonProps = require("@luauforge/bundled/dEh") }
			},
			Components = {
				EventReceivers = { OnGameLeaveReceiver = require("@luauforge/bundled/dEk") },
				ExperienceDetails = { ExperienceRatings = require("@luauforge/bundled/dES") },
				Games = {
					AppFeaturedGameTileTwoByTwo = require("@luauforge/bundled/dFd"),
					GameGridSelector = require("@luauforge/bundled/dFs"),
					GameGridTable = require("@luauforge/bundled/dFA"),
					OmniFeedAutoRefresher = require("@luauforge/bundled/dFG")
				},
				Generic = { GridView = require("@luauforge/bundled/dFy") },
				Search = {
					SearchTypeSelection = {
						Context = require("@luauforge/bundled/dGj"),
						SearchSelectionTypeHeader = require("@luauforge/bundled/dGk")
					}
				}
			},
			DesignTokenMappers = { experienceDetailsTokenMapper = require("@luauforge/bundled/dGl") },
			Enum = {
				SearchRetrievalStatus = require("@game/CorePackages/Packages/_Index/RoduxNetworking/RoduxNetworking/NetworkStatus/EnumNetworkStatus"),
				PaginationMethod = require("@luauforge/bundled/dDK")
			},
			Flags = {
				FFlagSearchEmphasisViewportNonSdui = require("@luauforge/bundled/dDS"),
				GetFFlagEnableHomePageUpsellCard = require("@luauforge/bundled/dGm"),
				GetFFlagFixFetchNextOmniWithoutPageToken = require("@luauforge/bundled/dEO"),
				GetFFlagLuaAppUpdateGameSortGridRowHeight10ft = require("@luauforge/bundled/dFz"),
				GetFFlagShowCreatorNameOnEmphasisSearchTileIXP = require("@luauforge/bundled/dDG")
			},
			Http = {
				Requests = {
					DiscoveryApi = {
						OmniGetRecommendationsMetadata = require("@luauforge/bundled/dGn")
					},
					GamesApi = { GetSearchLandingPageSuggestion = require("@luauforge/bundled/dGo") },
					SearchGetOmniSearch = require("@luauforge/bundled/dGp")
				}
			},
			Models = {
				DiscoveryApi = {
					OmniRecommendations = require("@luauforge/bundled/dEN"),
					getFormattedTextSearchEntry = require("@luauforge/bundled/dDN")
				},
				GamesApi = {
					GameMediaEntry = require("@luauforge/bundled/dGq"),
					GameSearchEntry = require("@luauforge/bundled/dDE")
				},
				GameSortGroup = require("@luauforge/bundled/dGr"),
				SearchInGames = require("@luauforge/bundled/dDH")
			},
			Reducers = {
				Games = {
					GameMedia = require("@luauforge/bundled/dGs"),
					GameSortGroups = require("@luauforge/bundled/dGt"),
					OmniRecommendations = require("@luauforge/bundled/dGu"),
					OmniRecommendationsRefreshTime = require("@luauforge/bundled/dGv")
				},
				FetchHomePageDataStatusAll = require("@luauforge/bundled/dGw"),
				GamesPageDataStatus = require("@luauforge/bundled/dGy"),
				HomePageDataStatus = require("@luauforge/bundled/dGA"),
				HomePageUpsellCardVariation = require("@luauforge/bundled/dGC"),
				OmniRecommendationsMetadataRetrievalStatus = require("@luauforge/bundled/dGD"),
				RequestsStatus = require("@luauforge/bundled/dGE")
			},
			Thunks = {
				Games = {
					ApiFetchGameMedia = require("@luauforge/bundled/dGG"),
					ApiFetchGamesData = require("@luauforge/bundled/dGI"),
					ApiFetchGamesInSort = require("@luauforge/bundled/dGJ"),
					RefreshExpiringSortTokens = require("@luauforge/bundled/dGL"),
					updateGamesSortData = require("@luauforge/bundled/dFL")
				},
				Omni = {
					ApiFetchOmniRecommendations = require("@luauforge/bundled/dEu"),
					ApiFetchOmniRecommendationsMetadata = require("@luauforge/bundled/dGM"),
					parseAndAddContentMetadata = require("@luauforge/bundled/dEE")
				},
				Search = {
					ApiFetchGameSearchResults = require("@luauforge/bundled/dGN"),
					ApiFetchSearchLandingPage = require("@luauforge/bundled/dGR"),
					HandleGameSearchResults = require("@luauforge/bundled/dDi")
				},
				FetchAdditionalFriendsInfo = require("@luauforge/bundled/dGS"),
				FetchDataWithErrorToasts = require("@luauforge/bundled/dGT"),
				FetchGamesPageData = require("@luauforge/bundled/dGV"),
				FetchHomePageData = require("@luauforge/bundled/dGX"),
				FetchHomePageContactMethodModuleVariation = require("@luauforge/bundled/dGZ"),
				PostHomePageContactMethodModuleVariationDismiss = require("@luauforge/bundled/dIb"),
				FetchUserDataForHomePage = require("@luauforge/bundled/dHb"),
				LegacyUpdateUsers = require("@game/CoreGui/RobloxGui/Modules/Settings/Pages/ShareGame/Thunks/ApiFetchUsersFriends"),
				RefreshGameSorts = require("@luauforge/bundled/dId")
			},
			Util = {
				Omni = { OmniUtils = require("@luauforge/bundled/dED") }
			}
		},
		Personalization = {
			Analytics = {
				queryImpressionsEvent = require("@luauforge/bundled/dIe"),
				querySuggestionClicked = require("@luauforge/bundled/dIf")
			},
			Games = {
				DataStore = { GenerateTopicContents = require("@luauforge/bundled/dEB") },
				Discovery = { DiscoveryNextPageId = require("@luauforge/bundled/dIg") },
				GameCollectionCarousel = require("@luauforge/bundled/dIh"),
				useLoadGamesForSortFromGamesApi = require("@luauforge/bundled/dIo"),
				useLoadMoreGames = require("@luauforge/bundled/dIp")
			},
			OmniFeed = {
				DataStore = {
					AddExploreOmniItems = require("@luauforge/bundled/dGi"),
					AddSearchResultsOmniFeed = require("@luauforge/bundled/dDM"),
					ClearFeedItemRenderedRows = require("@luauforge/bundled/dIq"),
					ClearGameGridFlexFeedItemBounds = require("@luauforge/bundled/dIr"),
					FeedItemModel = require("@luauforge/bundled/dIs"),
					GameGridFlexFeedItemBounds = require("@luauforge/bundled/dIt"),
					OmniItemsGlobalLayoutData = require("@luauforge/bundled/dIv"),
					SetGameGridFlexFeedItemInput = require("@luauforge/bundled/dIu"),
					SetFeedItemRenderedRows = require("@luauforge/bundled/dIw"),
					useUpdateFeedItemRenderedRows = require("@luauforge/bundled/dIx")
				},
				FeedItems = {
					GameCarouselFeedItem = require("@luauforge/bundled/dIy"),
					GameFiltersFeedItem = require("@luauforge/bundled/dIB"),
					HomeGameGridFlexFeedItem = require("@luauforge/bundled/dID"),
					SearchGameGridFeedItem = require("@luauforge/bundled/dII"),
					SearchTextFeedItem = require("@luauforge/bundled/dIN"),
					SongCarouselFeedItem = require("@luauforge/bundled/dIQ")
				},
				OmniFeedImpressionsDetector = require("@luauforge/bundled/dJh"),
				OmniFeedProps = require("@luauforge/bundled/dIz"),
				resolveSearchViewportSize = require("@luauforge/bundled/dGQ"),
				useGridFlexFeedItemBounds = require("@luauforge/bundled/dIH")
			},
			Search = {
				FIntSearchLandingPageSideMargin = require("@luauforge/bundled/dIA"),
				mapContentTypeToTreatmentType = require("@luauforge/bundled/dDL"),
				SearchConstants = require("@luauforge/bundled/dJi"),
				SearchPill = require("@luauforge/bundled/dJj"),
				SearchTextBanner = require("@luauforge/bundled/dIO")
			},
			Sessions = {
				DataStore = {
					PageSessionTimestamp = module.PageSessionTimestamp,
					SetPageSessionTimestamp = module.SetPageSessionTimestamp
				},
				DiscoverPageSession = require("@luauforge/bundled/dFK"),
				SearchLandingPageSession = require("@luauforge/bundled/dJk")
			}
		}
	}
}
