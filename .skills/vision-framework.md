# Vision Framework Patterns

## Description
Implement computer vision in iOS apps using Vision framework for image analysis, object detection, and text recognition.

## When to Use
- Image classification and object detection
- Text recognition (OCR)
- Face detection and analysis
- Barcode scanning
- Image similarity matching

## Text Recognition (OCR)

```swift
import Vision

func recognizeText(in image: CGImage) async throws -> [String] {
    let request = VNRecognizeTextRequest { request, error in
        guard let observations = request.results as? [VNRecognizedTextObservation],
              error == nil else {
            return
        }
        
        let recognizedStrings = observations.compactMap { observation in
            observation.topCandidates(1).first?.string
        }
    }
    
    let handler = VNImageRequestHandler(cgImage: image, options: [:])
    try handler.perform([request])
    
    return request.results?.compactMap { $0 as? VNRecognizedTextObservation }
        .compactMap { $0.topCandidates(1).first?.string } ?? []
}
```

## Object Detection

```swift
func detectObjects(in image: CGImage) async throws -> [VNRecognizedObjectObservation] {
    let request = VNRecognizeObjectsRequest { request, error in
        guard let observations = request.results as? [VNRecognizedObjectObservation],
              error == nil else {
            return
        }
    }
    
    let handler = VNImageRequestHandler(cgImage: image, options: [:])
    try handler.perform([request])
    
    return request.results as? [VNRecognizedObjectObservation] ?? []
}
```

## Face Detection

```swift
func detectFaces(in image: CGImage) async throws -> [VNFaceObservation] {
    let request = VNDetectFaceLandmarksRequest { request, error in
        guard let faces = request.results as? [VNFaceObservation],
              error == nil else {
            return
        }
    }
    
    let handler = VNImageRequestHandler(cgImage: image, options: [:])
    try handler.perform([request])
    
    return request.results as? [VNFaceObservation] ?? []
}
```

## Barcode Scanning

```swift
func scanBarcode(in image: CGImage) async throws -> [String] {
    let request = VNDetectBarcodesRequest { request, error in
        guard let barcodes = request.results as? [VNBarcodeObservation],
              error == nil else {
            return
        }
    }
    
    let handler = VNImageRequestHandler(cgImage: image, options: [:])
    try handler.perform([request])
    
    return request.results?.compactMap { ($0 as? VNBarcodeObservation)?.payloadStringValue } ?? []
}
```

## Image Classification

```swift
func classifyImage(_ image: CGImage) async throws -> String {
    let request = VNClassifyImageRequest { request, error in
        guard let classifications = request.results as? [VNClassificationObservation],
              error == nil else {
            return
        }
    }
    
    let handler = VNImageRequestHandler(cgImage: image, options: [:])
    try handler.perform([request])
    
    return request.results?
        .compactMap { $0 as? VNClassificationObservation }
        .first?.identifier ?? "Unknown"
}
```

## iOS Camera Integration

```swift
import AVFoundation

struct CameraView: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> CameraViewController {
        CameraViewController()
    }
    
    func updateUIViewController(_ uiViewController: CameraViewController, context: Context) {}
}

class CameraViewController: UIViewController, AVCaptureVideoDataOutputSampleBufferDelegate {
    private var captureSession: AVCaptureSession?
    private var previewLayer: AVCaptureVideoPreviewLayer?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupCamera()
    }
    
    private func setupCamera() {
        captureSession = AVCaptureSession()
        guard let captureSession = captureSession,
              let device = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .back),
              let input = try? AVCaptureDeviceInput(device: device) else {
            return
        }
        
        captureSession.addInput(input)
        
        let output = AVCaptureVideoDataOutput()
        output.setSampleBufferDelegate(self, queue: DispatchQueue(label: "cameraQueue"))
        captureSession.addOutput(output)
        
        previewLayer = AVCaptureVideoPreviewLayer(session: captureSession)
        previewLayer?.frame = view.layer.bounds
        previewLayer?.videoGravity = .resizeAspectFill
        view.layer.addSublayer(previewLayer!)
        
        captureSession.startRunning()
    }
}
```

## Performance Tips

1. Use `VNImageRequestHandler` for static images
2. Use `VNSequenceRequestHandler` for video streams
3. Process on background threads
4. Batch requests when possible
5. Use confidence thresholds to filter results

## Common Mistakes

1. **Not requesting camera permission** - Always check `AVCaptureDevice.authorizationStatus`
2. **Processing on main thread** - Vision requests can be slow
3. **Ignoring orientation** - Handle device rotation
4. **Missing error handling** - Always check for errors in completion handlers

## Resources

- [Vision Framework Docs](https://developer.apple.com/documentation/vision)
- [Apple Vision Sample](https://developer.apple.com/documentation/vision/recognizing_objects_in_live_camera_feeds)
