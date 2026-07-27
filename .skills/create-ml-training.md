# Create ML Training

## Description
Train custom machine learning models on-device or in Xcode using Create ML for iOS/macOS apps.

## When to Use
- Building custom image classifiers
- Training text classifiers
- Creating sound classification models
- Building recommendation systems
- On-device model training

## Image Classification Training

```swift
import CreateML

// Train image classifier
let trainingData = MLImageClassifier.DataSource.labeledDirectories(
    at: URL(fileURLWithPath: "/path/to/training/data")
)

let classifier = try MLImageClassifier(
    trainingData: trainingData,
    parameters: MLImageClassifier.ModelParameters(
        validation: .split(strategy: .automatic),
        maxIterations: 20,
        augmentation: [.crop, .flip, .rotation]
    )
)

// Save model
try classifier.write(to: URL(fileURLWithPath: "/path/to/MyClassifier.mlmodel"))
```

## Text Classification Training

```swift
import CreateML

let trainingData = MLTextClassifier.DataSource.labeledTexts(
    at: URL(fileURLWithPath: "/path/to/texts.csv")
)

let classifier = try MLTextClassifier(
    trainingData: trainingData,
    parameters: MLTextClassifier.ModelParameters(
        validation: .split(strategy: .automatic),
        algorithm: .maxEnt(revision: 1)
    )
)

try classifier.write(to: URL(fileURLWithPath: "/path/to/TextClassifier.mlmodel"))
```

## Sound Classification Training

```swift
import CreateML

let trainingData = MLSoundClassifier.DataSource.labeledDirectories(
    at: URL(fileURLWithPath: "/path/to/sounds")
)

let classifier = try MLSoundClassifier(
    trainingData: trainingData,
    parameters: MLSoundClassifier.ModelParameters(
        validation: .split(strategy: .automatic)
    )
)

try classifier.write(to: URL(fileURLWithPath: "/path/to/SoundClassifier.mlmodel"))
```

## Table-Based Training

```swift
import CreateML

let data = try MLDataTable(contentsOf: URL(fileURLWithPath: "/path/to/data.csv"))

let (trainingData, testingData) = data.randomSplit(by: 0.8, seed: 42)

let regressor = try MLBoostedTreeRegressor(
    trainingData: trainingData,
    targetColumn: "target",
    parameters: MLBoostedTreeRegressor.ModelParameters(
        validation: .evaluation 数据(trainingData: testingData)
    )
)

try regressor.write(to: URL(fileURLWithPath: "/path/to/Model.mlmodel"))
```

## iOS Integration

```swift
import CoreML
import Vision

func classifyImage(_ image: CGImage) throws -> String {
    let model = try VNCoreMLModel(for: MyClassifier().model)
    
    let request = VNCoreMLRequest(model: model) { request, error in
        guard let results = request.results as? [VNClassificationObservation],
              let topResult = results.first else {
            return
        }
    }
    
    let handler = VNImageRequestHandler(cgImage: image, options: [:])
    try handler.perform([request])
    
    return request.results?.first?.identifier ?? "Unknown"
}
```

## Model Evaluation

```swift
import CreateML

// Get metrics
let metrics = classifier.evaluation(on: testingData)

print("Accuracy: \(metrics.classificationError)")
print("Precision: \(metrics.precision)")
print("Recall: \(metrics.recall)")
print("F1 Score: \(metrics.f1Score)")
```

## Data Preparation

### Labeled Directories Structure
```
training-data/
├── cats/
│   ├── cat1.jpg
│   ├── cat2.jpg
│   └── ...
├── dogs/
│   ├── dog1.jpg
│   ├── dog2.jpg
│   └── ...
└── birds/
    ├── bird1.jpg
    ├── bird2.jpg
    └── ...
```

### CSV Format for Text
```csv
text,label
"I love this app",positive
"This is terrible",negative
"Great experience",positive
```

## Performance Tips

1. Start with at least 100 samples per class
2. Use data augmentation for small datasets
3. Split data 80/20 for training/validation
4. Monitor overfitting with validation metrics
5. Export to CoreML for iOS deployment

## Common Mistakes

1. **Insufficient training data** - Need enough samples per class
2. **Class imbalance** - Balance samples across categories
3. **No validation split** - Always validate on held-out data
4. **Ignoring augmentation** - Use augmentation for small datasets
5. **Not testing on device** - Test on real iOS hardware

## Resources

- [Create ML Docs](https://developer.apple.com/documentation/createml)
- [Apple Create ML Sample](https://developer.apple.com/machine-learning/models/)
