import XCTest
@testable import NexusExamples
import ComposableArchitecture

final class NexusTests: XCTestCase {
    
    func testItemListFeature() async {
        let store = TestStore(
            initialState: ItemListFeature.State()
        ) {
            ItemListFeature()
        } withDependencies: {
            $0.itemClient = .testValue
            $0.analyticsClient = .testValue
            $0.uuid = .constant(UUID(uuidString: "00000000-0000-0000-0000-000000000001")!)
        }
        
        await store.send(.onAppear) {
            $0.isLoading = true
        }
        
        await store.receive(.itemsLoaded(.success([]))) {
            $0.isLoading = false
        }
    }
    
    func testSearchFiltering() async {
        let item1 = Item(id: UUID(), name: "Apple", description: "A fruit", createdAt: Date())
        let item2 = Item(id: UUID(), name: "Banana", description: "Another fruit", createdAt: Date())
        
        let store = TestStore(
            initialState: ItemListFeature.State(
                items: [item1, item2]
            )
        ) {
            ItemListFeature()
        }
        
        await store.send(.searchChanged("Apple")) {
            $0.searchText = "Apple"
        }
        
        // Verify filtering works
        XCTAssertEqual(store.state.filteredItems.count, 1)
        XCTAssertEqual(store.state.filteredItems.first?.name, "Apple")
    }
    
    func testAddItem() async {
        let store = TestStore(
            initialState: ItemListFeature.State()
        ) {
            ItemListFeature()
        } withDependencies: {
            $0.itemClient = .testValue
        }
        
        let newItem = Item(id: UUID(), name: "New", description: "A new item", createdAt: Date())
        
        await store.send(.addItem(newItem)) {
            $0.items = [newItem]
        }
    }
}