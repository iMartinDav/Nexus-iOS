# SwiftData Patterns

## Description
Implement modern persistence with SwiftData for iOS 17+. Replaces Core Data with Swift-native syntax.

## When to Use
- Building new apps requiring persistence
- Migrating from Core Data
- Implementing cloud sync with CloudKit
- Building offline-first apps

## Model Definition

```swift
import SwiftData

@Model
class Task {
    var id: UUID
    var title: String
    var isCompleted: Bool
    var createdAt: Date
    var category: Category?
    
    @Relationship(deleteRule: .cascade)
    var subtasks: [Subtask]
    
    init(title: String) {
        self.id = UUID()
        self.title = title
        self.isCompleted = false
        self.createdAt = Date()
    }
}

@Model
class Category {
    var name: String
    var color: String
    
    @Relationship(inverse: \Task.category)
    var tasks: [Task]
}
```

## ModelContainer Setup

```swift
@main
struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [Task.self, Category.self])
    }
}
```

## CRUD Operations

### Create
```swift
func addTask(title: String, in context: ModelContext) {
    let task = Task(title: title)
    context.insert(task)
    try? context.save()
}
```

### Read
```swift
@Query(
    filter: #Predicate<Task> { $0.isCompleted == false },
    sort: \.createdAt,
    order: .reverse
) private var pendingTasks: [Task]
```

### Update
```swift
func toggleTask(_ task: Task, in context: ModelContext) {
    task.isCompleted.toggle()
    try? context.save()
}
```

### Delete
```swift
func deleteTask(_ task: Task, in context: ModelContext) {
    context.delete(task)
    try? context.save()
}
```

## CloudKit Sync

```swift
let config = ModelConfiguration(
    "MyApp",
    cloudKitDatabase: .automatic
)

let container = try ModelContainer(
    for: Task.self, Category.self,
    configurations: config
)
```

## Migration

```swift
let config = ModelConfiguration(
    "MyApp",
    allowsSave: true,
    migrationPlan: MyAppMigrationPlan.self
)

enum MyAppMigrationPlan: SchemaMigrationPlan {
    static var schemas: [VersionedSchema.Type] {
        [SchemaV1.self, SchemaV2.self]
    }
    
    static var stages: [MigrationStage] {
        [MigrationStage.lightweight(fromVersion: SchemaV1.self, toVersion: SchemaV2.self)]
    }
}
```

## Preview Provider

```swift
#Preview {
    ContentView()
        .modelContainer(for: Task.self, inMemory: true)
}
```

## Common Patterns

### Search
```swift
@Query(filter: #Predicate<Task> { task in
    task.title.localizedStandardContains(searchText)
}) private var searchResults: [Task]
```

### Sorting
```swift
@Query(sort: \.createdAt, order: .reverse) private var tasks: [Task]
```

### Filtering
```swift
@Query(filter: #Predicate<Task> { $0.category?.name == "Work" }) private var workTasks: [Task]
```

## Performance Tips

1. Use `@Query` for automatic updates
2. Batch operations with `context.insert(contentsOf:)`
3. Background contexts for heavy operations
4. Use `#Predicate` for type-safe filtering
5. Enable CloudKit for sync across devices

## Common Mistakes

1. **Forgetting to save** - Always call `context.save()` after mutations
2. **Not using @Model** - Use `@Model` macro, not `@objc`
3. **Ignoring relationships** - Define proper delete rules
4. **Missing CloudKit setup** - Configure CloudKit container in Xcode

## Resources

- [SwiftData Docs](https://developer.apple.com/documentation/swiftdata)
- [Hacking with SwiftData](https://www.hackingwithswift.com/quick-start/swiftdata)
