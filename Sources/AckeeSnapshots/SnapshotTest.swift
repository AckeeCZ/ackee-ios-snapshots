import Foundation
import SnapshotTesting
import SwiftUI

/// Represents default setup of taken snapshots
///
/// ## Usage
///
/// Create your global instance in your shared testing module (lets call it _AppTesting_):
///
/// ```swift
/// public let assertSnapshot = SnapshotTest(
///     devices: [
///         .iPhone8,
///         .iPhone13ProMax,
///         .iPadPro11,
///         .iPadPro12_9
///     ],
///     record: false,
///     displayScale: 1,
///     contentSizes: [.extraExtraExtraLarge, .large, .small],
///     colorSchemes: [.light, .dark]
/// )
/// ```
/// Then you can import your testing module and assert your snapshots:
/// ```swift
/// import AppTesting
/// import XCTest
///
/// func test_appearance() {
///     assertSnapshot.devices(SubjectView())
/// }
/// ```
///
/// Properties of this object are not published so its interface is as clean as possible
public struct SnapshotTest {
    let devices: [SnapshotDevice]
    let record: Bool
    let displayScale: CGFloat?
    let drawHierarchyInKeyWindow: Bool
    let contentSizes: any Collection<SnapshotContentSize>
    let colorSchemes: any Collection<SnapshotColorScheme>
    let contrasts: any Collection<SnapshotContrast>
    let perceptualPrecision: Float

    // MARK: - Initializers

    /// Create new snapshot test configuration
    /// - Parameters:
    ///   - devices: Default devices for snapshot tests
    ///   - record: Default record value
    ///   - contentSizes: Default content sizes
    ///   - colorSchemes: Default color schemes
    ///   - contrasts: Default accessibility contrasts. Defaults to `[.normal]` to preserve existing snapshot names
    ///   - perceptualPrecision: How much a pixel color must match the reference color, see swift-snapshot-testing `perceptualPrecision`.
    ///     Applies to image snapshots of SwiftUI views. All pixels must still match.
    public init(
        devices: [SnapshotDevice],
        record: Bool,
        displayScale: CGFloat?,
        contentSizes: any Collection<SnapshotContentSize>,
        colorSchemes: any Collection<SnapshotColorScheme>,
        contrasts: any Collection<SnapshotContrast> = [.normal],
        drawHierarchyInKeyWindow: Bool = false,
        perceptualPrecision: Float = 1
    ) {
        self.devices = devices
        self.record = record
        self.displayScale = displayScale
        self.drawHierarchyInKeyWindow = drawHierarchyInKeyWindow
        self.contentSizes = contentSizes
        self.colorSchemes = colorSchemes
        self.contrasts = contrasts
        self.perceptualPrecision = perceptualPrecision

        // Register the test observer to clean counter between test cases
        CleanCounterBetweenTestCases.registerIfNeeded()
    }

    /// Composes the snapshot name suffix for a color scheme + contrast pair.
    /// Non-`.high` contrast returns just the color scheme name to preserve
    /// existing snapshot filenames for configurations that don't use contrast.
    func appearanceName(colorScheme: SnapshotColorScheme, contrast: SnapshotContrast) -> String {
        switch contrast {
        case .high:
            return "\(colorScheme.name)_\(contrast.name)"
        case .normal, .unspecified:
            return colorScheme.name
        }
    }

    /// Shared assertion logic for any view type
    @MainActor
    func assertAny<Subject, Format>(
        _ subject: Subject,
        record: Bool?,
        wait: TimeInterval,
        precision: Double,
        strategy: Snapshotting<Subject, Format>,
        deviceName: String = "",
        name: String = "",
        nameAddition: String? = nil,
        file: StaticString,
        testName: String,
        line: UInt
    ) {
        assertSnapshot(
            of: subject,
            as: wait > 0 ? .wait(for: wait, on: strategy) : strategy,
            named: getSnapshotName(file: file, testName: testName, deviceName: deviceName, name: name, nameAddition: nameAddition),
            record: record ?? self.record,
            file: file,
            testName: testName,
            line: line
        )
    }

    @MainActor
    private func getSnapshotName(
        file: StaticString,
        testName: String,
        deviceName: String,
        name: String,
        nameAddition: String?
    ) -> String {
        let filePath = "\(file)"
        let keyBaseParts: [String] = [filePath, testName, deviceName, name, nameAddition]
            .compactMap { $0 }
            .filter { !$0.isEmpty }
        
        let counterKey = keyBaseParts.joined(separator: "_")
        let snapshotIndex = snapshotCounter.next(for: counterKey)
        let nameComponents = snapshotIndex == 0 ? [deviceName, name, nameAddition] : [deviceName, name, nameAddition, "\(snapshotIndex)"]
        let combinedName = (nameComponents.compactMap { $0 }.filter { !$0.isEmpty }.joined(separator: "_"))
        
        return sanitizePathComponent(combinedName)
    }
    
    func sanitizePathComponent(_ string: String) -> String {
        string
            .replacingOccurrences(of: "\\W+", with: "-", options: .regularExpression)
            .replacingOccurrences(of: "^-|-$", with: "", options: .regularExpression)
    }
}
