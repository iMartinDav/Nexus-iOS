#!/usr/bin/env bash
set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

usage() {
    echo -e "Usage: $0 <FeatureName> [--tca] [--swiftdata]"
    echo -e ""
    echo -e "Options:"
    echo -e "  --tca         Include TCA reducer boilerplate"
    echo -e "  --swiftdata   Include SwiftData model"
    echo -e "  -h, --help    Show this help"
    exit 1
}

if [ $# -lt 1 ] || [ "$1" = "-h" ] || [ "$1" = "--help" ]; then
    usage
fi

FEATURE_NAME=$1
shift

USE_TCA=0
USE_SWIFTDATA=0

while [[ "$#" -gt 0 ]]; do
    case $1 in
        --tca) USE_TCA=1 ;;
        --swiftdata) USE_SWIFTDATA=1 ;;
        *) echo "Unknown parameter: $1"; usage ;;
    esac
    shift
done

echo -e "${BLUE}🔨 Scaffolding feature: $FEATURE_NAME${NC}"

# Create directory structure
mkdir -p "Sources/Features/$FEATURE_NAME"
mkdir -p "Sources/Features/$FEATURE_NAME/Views"
mkdir -p "Sources/Features/$FEATURE_NAME/Models"

# Generate View
cat > "Sources/Features/$FEATURE_NAME/Views/${FEATURE_NAME}View.swift" << EOF
import SwiftUI
import ComposableArchitecture

struct ${FEATURE_NAME}View: View {
    let store: StoreOf<${FEATURE_NAME}Feature>
    
    var body: some View {
        WithPerceptionTracking {
            VStack {
                Text("${FEATURE_NAME}")
                    .font(.largeTitle)
            }
            .task {
                store.send(.onAppear)
            }
        }
    }
}

#Preview {
    ${FEATURE_NAME}View(
        store: Store(
            initialState: ${FEATURE_NAME}Feature.State(),
            reducer: { ${FEATURE_NAME}Feature() }
        )
    )
}
EOF

# Generate TCA Feature if requested
if [ $USE_TCA -eq 1 ]; then
    cat > "Sources/Features/$FEATURE_NAME/${FEATURE_NAME}Feature.swift" << EOF
import ComposableArchitecture

@Reducer
struct ${FEATURE_NAME}Feature {
    @ObservableState
    struct State: Equatable {
        var isLoading: Bool = false
    }
    
    enum Action: Equatable, Sendable {
        case onAppear
        case dataLoaded(Result<Data, EquatableError>)
    }
    
    var body: some ReducerOf<Self> {
        Reduce { state, action in
            switch action {
            case .onAppear:
                state.isLoading = true
                return .none
                
            case .dataLoaded(.success):
                state.isLoading = false
                return .none
                
            case .dataLoaded(.failure):
                state.isLoading = false
                return .none
            }
        }
    }
}
EOF
fi

# Generate SwiftData Model if requested
if [ $USE_SWIFTDATA -eq 1 ]; then
    cat > "Sources/Features/$FEATURE_NAME/Models/${FEATURE_NAME}Model.swift" << EOF
import SwiftData

@Model
final class ${FEATURE_NAME}Model {
    var id: UUID
    var name: String
    var createdAt: Date
    
    init(id: UUID = UUID(), name: String, createdAt: Date = Date()) {
        self.id = id
        self.name = name
        self.createdAt = createdAt
    }
}
EOF
fi

echo -e "${GREEN}✅ Feature scaffolded successfully!${NC}"
echo -e "Created:"
echo -e "  - Sources/Features/$FEATURE_NAME/Views/${FEATURE_NAME}View.swift"
if [ $USE_TCA -eq 1 ]; then
    echo -e "  - Sources/Features/$FEATURE_NAME/${FEATURE_NAME}Feature.swift"
fi
if [ $USE_SWIFTDATA -eq 1 ]; then
    echo -e "  - Sources/Features/$FEATURE_NAME/Models/${FEATURE_NAME}Model.swift"
fi