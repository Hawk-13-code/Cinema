import XCTest

final class CinemaUITests: XCTestCase {
    private var app: XCUIApplication!

    override func setUp() {
        super.setUp()
        continueAfterFailure = false
        app = XCUIApplication()
        app.launch()
    }

    func testHomeShowsCinemaPoster() {
        XCTAssertTrue(app.staticTexts["home.title"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.buttons["home.featured.details"].exists)
    }

    func testFeaturedMovieOpensDetails() {
        let detailsButton = app.buttons["home.featured.details"]
        XCTAssertTrue(detailsButton.waitForExistence(timeout: 5))
        detailsButton.tap()
        XCTAssertTrue(app.staticTexts["movie.detail.title"].waitForExistence(timeout: 5))
        XCTAssertEqual(app.staticTexts["movie.detail.title"].label, "Дюна: Часть вторая")
    }

    func testCanAddMovieToFavorites() {
        let favoriteButton = app.buttons["favorite.toggle.3"].firstMatch
        XCTAssertTrue(favoriteButton.waitForExistence(timeout: 5))
        if favoriteButton.value as? String != "Избранное" {
            favoriteButton.tap()
        }
        XCTAssertEqual(favoriteButton.value as? String, "Избранное")
    }

    func testFavoritesTabShowsSavedMovie() {
        let favoriteButton = app.buttons["favorite.toggle.3"].firstMatch
        XCTAssertTrue(favoriteButton.waitForExistence(timeout: 5))
        if favoriteButton.value as? String != "Избранное" {
            favoriteButton.tap()
        }
        app.tabBars.buttons["tab.favorites"].tap()
        XCTAssertTrue(app.descendants(matching: .any)["movie.card.3"].waitForExistence(timeout: 5))
    }

    func testSearchFiltersMoviesByTitle() {
        app.tabBars.buttons["tab.search"].tap()
        let searchField = app.textFields["search.field"]
        XCTAssertTrue(searchField.waitForExistence(timeout: 5))
        searchField.tap()
        searchField.typeText("Интерстеллар")
        XCTAssertTrue(app.descendants(matching: .any)["movie.card.1"].waitForExistence(timeout: 5))
        XCTAssertFalse(app.descendants(matching: .any)["movie.card.2"].exists)
    }

    func testFavoritePersistsAfterApplicationRestart() {
        let favoriteButton = app.buttons["favorite.toggle.3"].firstMatch
        XCTAssertTrue(favoriteButton.waitForExistence(timeout: 5))
        if favoriteButton.value as? String != "Избранное" {
            favoriteButton.tap()
        }

        app.terminate()
        app.launch()
        app.tabBars.buttons["tab.favorites"].tap()
        XCTAssertTrue(app.descendants(matching: .any)["movie.card.3"].waitForExistence(timeout: 5))
    }
}
