// TCAReducerExample.swift
// Nexus-iOS - Modern TCA Reducer Pattern
// Based on swift-composable-architecture 1.0+

import ComposableArchitecture
import SwiftUI

// MARK: - Feature Domain

/// The Composable Architecture (TCA) feature definition.
/// This follows the modern TCA 1.0+ patterns with @Dependency.
@Reducer
struct ItemListFeature {
    
    // MARK: - State
    
    @ObservableState
    struct State: Equatable {
        var items: IdentifiedArrayOf<Item> = []
        var isLoading: Bool = false
        var error: String?
        var searchText: String = ""
        
        var filteredItems: [Item] {
            if searchText.isEmpty {
                return Array(items)
            }
            return items.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
        }
    }
    
    // MARK: - Action
    
    enum Action: Equatable, Sendable {
        case onAppear
        case searchChanged(String)
        case itemsLoaded(Result<[Item], EquatableError>)
        case itemTapped(Item.ID)
        case addItem(Item)
        case deleteItems(at: IndexSet)
        case refresh
    }
    
    // MARK: - Dependencies
    
    @Dependency(\.itemClient) var itemClient
    @Dependency(\.analyticsClient) var analyticsClient
    @Dependency(\.uuid) var uuid
    
    // MARK: - Reducer
    
    var body: some ReducerOf<Self> {
        Reduce { state, action in
            switch action {
            case .onAppear:
                state.isLoading = true
                return .run { send in
                    do {
                        let items = try await itemClient.fetch()
                        await send(.itemsLoaded(.success(items)))
                    } catch {
                        await send(.itemsLoaded(.failure(EquatableError(error))))
                    }
                }
                
            case let .searchChanged(text):
                state.searchText = text
                return .none
                
            case let .itemsLoaded(.success(items)):
                state.isLoading = false
                state.items = IdentifiedArray(uniqueElements: items)
                return .none
                
            case let .itemsLoaded(.failure(error)):
                state.isLoading = false
                state.error = error.localizedDescription
                return .none
                
            case let .itemTapped(id):
                analyticsClient.track(.itemOpened(id: id))
                return .none
                
            case let .addItem(item):
                state.items.append(item)
                return .run { _ in
                    try await itemClient.save(item)
                }
                
            case let .deleteItems(indexSet):
                let idsToDelete = indexSet.map { state.filteredItems[$0].id }
                state.items.removeAll { idsToDelete.contains($0.id) }
                return .run { _ in
                    for id in idsToDelete {
                        try await itemClient.delete(id)
                    }
                }
                
            case .refresh:
                state.isLoading = true
                return .run { send in
                    do {
                        let items = try await itemClient.fetch()
                        await send(.itemsLoaded(.success(items)))
                    } catch {
                        await send(.itemsLoaded(.failure(EquatableError(error))))
                    }
                }
            }
        }
    }
}

// MARK: - Models

struct Item: Identifiable, Equatable, Sendable {
    let id: UUID
    var name: String
    var description: String
    var createdAt: Date
}

// MARK: - Dependencies

/// Dependency client for item operations.
/// Register this in your App's Dependencies initializer.
struct ItemClient {
    var fetch: @Sendable () async throws -> [Item]
    var save: @Sendable (Item) async throws -> Void
    var delete: @Sendable (UUID) async throws -> Void
}

extension ItemClient: DependencyKey {
    static let liveValue = ItemClient(
        fetch: { try await APIClient.shared.fetchItems() },
        save: { try await APIClient.shared.saveItem($0) },
        delete: { try await APIClient.shared.deleteItem(id: $0) }
    )
    
    static let testValue = ItemClient(
        fetch: { [] },
        save: { _ in },
        delete: { _ in }
    )
}

extension DependencyValues {
    var itemClient: ItemClient {
        get { self[ItemClient.self] }
        set { self[ItemClient.self] = newValue }
    }
}

// MARK: - View

struct ItemListView: View {
    let store: StoreOf<ItemListFeature>
    
    var body: some View {
        WithPerceptionTracking {
            List {
                ForEach(store.filteredItems) { item in
                    Button {
                        store.send(.itemTapped(item.id))
                    } label: {
                        VStack(alignment: .leading) {
                            Text(item.name)
                                .font(.headline)
                            Text(item.description)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .onDelete { indexSet in
                    store.send(.deleteItems(at: indexSet))
                }
            }
            .searchable(text: Binding(
                get: { store.searchText },
                set: { store.send(.searchChanged($0)) }
            ))
            .overlay {
                if store.isLoading {
                    ProgressView()
                }
            }
            .task {
                store.send(.onAppear)
            }
            .refreshable {
                store.send(.refresh)
            }
        }
    }
}

// MARK: - Preview

#Preview {
    ItemListView(
        store: Store(
            initialState: ItemListFeature.State(
                items: [
                    Item(id: UUID(), name: "Sample", description: "A sample item", createdAt: Date())
                ]
            ),
            reducer: { ItemListFeature() }
        )
    )
}