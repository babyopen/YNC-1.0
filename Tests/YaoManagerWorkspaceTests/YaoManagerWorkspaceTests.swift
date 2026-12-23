import XCTest
@testable import YaoManagerApp

final class YaoManagerWorkspaceTests: XCTestCase {
    func testMockRecipesLoad() async throws {
        let api = MockAPIClient()
        let recipes = try await api.fetchRecipes(keyword: "")
        XCTAssertEqual(recipes.count, 2)
    }

    func testInventoryExpiryStatus() {
        let now = Date()
        let batch = InventoryBatch(
            id: "1", materialName: "黑糖珍珠", batchCode: "B1",
            quantityText: "1kg", storageLocation: "保温锅",
            openedAt: now.addingTimeInterval(-3600),
            expiresAt: now.addingTimeInterval(3600)
        )
        XCTAssertEqual(batch.expiryStatus(relativeTo: now), .expiringSoon)
    }
}
