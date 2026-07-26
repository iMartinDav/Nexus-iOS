---
name: core-ml-integration
description: Integrate Core ML models into iOS apps
tags: [ios, coreml, machine-learning, on-device-ai, vision]
version: 1.0.0
author: Nexus-iOS
---

# Core ML Integration Skill

This skill enables integration of Core ML models into iOS apps for on-device AI.

## Prerequisites

```bash
# Install coremltools (Python)
pip install coremltools

# Install Xcode 15+ (for Core ML support)
```

## Quick Setup

When user asks to add Core ML, follow these steps:

### 1. Import Model

Convert a PyTorch/TensorFlow model to Core ML:

```python
import coremltools as ct
import torch

# Load your PyTorch model
model = torch.load("model.pt")
model.eval()

# Convert to Core ML
mlmodel = ct.convert(
    model,
    inputs=[ct.TensorType(shape=(1, 3, 224, 224))],
    classifier_config=ct.ClassifierConfig(["cat", "dog"]),
    minimum_deployment_target=ct.target.iOS17
)

# Save model
mlmodel.save("MyModel.mlpackage")
```

### 2. Add to Xcode Project

1. Drag `MyModel.mlpackage` into Xcode
2. Xcode auto-generates Swift interface
3. Build and run

### 3. Use in SwiftUI

```swift
import SwiftUI
import CoreML

struct ContentView: View {
    @State private var prediction: String = "Loading..."
    @State private var confidence: Double = 0.0
    
    let model: MyModel
    
    init() {
        do {
            let config = MLModelConfiguration()
            config.computeUnits = .all  // Use Neural Engine
            self.model = try MyModel(configuration: config)
        } catch {
            fatalError("Failed to load model: \(error)")
        }
    }
    
    var body: some View {
        VStack {
            Text("Prediction: \(prediction)")
            Text("Confidence: \(confidence * 100, specifier: "%.1f")%")
        }
        .task {
            await runInference()
        }
    }
    
    func runInference() async {
        // Prepare input
        guard let image = UIImage(named: "test"),
              let pixelBuffer = image.pixelBuffer() else { return }
        
        // Run prediction
        do {
            let input = MyModelInput(image: pixelBuffer)
            let output = try model.prediction(input: input)
            
            await MainActor.run {
                prediction = output.classLabel
                confidence = output.classLabelProbs[output.classLabel] ?? 0.0
            }
        } catch {
            print("Inference error: \(error)")
        }
    }
}
```

## Vision Framework Integration

```swift
import Vision
import CoreML

class ImageClassifier {
    let model: VNCoreMLModel
    
    init() throws {
        let config = MLModelConfiguration()
        config.computeUnits = .all
        
        let coreMLModel = try MyModel(configuration: config)
        self.model = try VNCoreMLModel(for: coreMLModel.model)
    }
    
    func classify(image: CGImage) async throws -> String {
        let request = VNCoreMLRequest(model: model) { request, error in
            if let error = error {
                throw error
            }
        }
        
        let handler = VNImageRequestHandler(cgImage: image, options: [:])
        try handler.perform([request])
        
        guard let results = request.results as? [VNClassificationObservation],
              let topResult = results.first else {
            throw NSError(domain: "Classifier", code: -1)
        }
        
        return topResult.identifier
    }
}
```

## Create ML (Train on Device)

```swift
import CreateML

// Train image classifier
let trainingData = MLImageClassifier.DataSource.labeledDirectories(
    in: URL(fileURLWithPath: "/path/to/images")
)

let classifier = try MLImageClassifier(
    trainingData: trainingData,
    parameters: MLImageClassifier.ModelParameters(
        validation: .split(strategy: .automatic),
        maxIterations: 20,
        augmentation: [.crop, .flip, .rotation]
    )
)

// Evaluate
let evaluation = classifier.evaluation(on: trainingData)
print("Training accuracy: \(evaluation.classificationError)")

// Export
try classifier.write(to: URL(fileURLWithPath: "MyClassifier.mlmodel"))
```

## On-Device LLM (iOS 17+)

```swift
import CoreML

class OnDeviceLLM {
    let model: MLModel
    
    init() throws {
        let config = MLModelConfiguration()
        config.computeUnits = .all
        
        // Load a small on-device model
        self.model = try MLModel(contentsOf: modelURL, configuration: config)
    }
    
    func generate(prompt: String) async throws -> String {
        // Tokenize input
        let input = try tokenize(prompt)
        
        // Run inference
        let output = try model.prediction(input: input)
        
        // Detokenize output
        return try detokenize(output)
    }
}
```

## Model Optimization

### Quantization

```python
import coremltools as ct

# Load model
model = ct.models.MLModel("MyModel.mlpackage")

# Quantize to INT8
quantized_model = ct.compression_utils.(
    model,
    mode="linear_quantization",
    dtype=ct.converters.mil.mil.types.type_mapping.np_uint8_dtype
)

quantized_model.save("MyModel Quantized.mlpackage")
```

### Pruning

```python
# Prune model for size reduction
pruned_model = ct.compression_utils.prune_weights(
    model,
    mode="threshold_based",
    threshold=0.01
)
```

## Performance Tips

1. **Use Neural Engine** - Set `computeUnits = .all`
2. **Batch predictions** - Process multiple inputs at once
3. **Cache models** - Load once, predict many times
4. **Background inference** - Use `Task.detached` for heavy computation
5. **Model size** - Keep under 100MB for smooth UX

## Best Practices

1. **Test on device** - Neural Engine varies by chip
2. **Handle errors** - Model loading can fail
3. **Privacy** - On-device processing keeps data private
4. **Battery** - Heavy inference drains battery
5. **Accessibility** - Provide fallback for older devices