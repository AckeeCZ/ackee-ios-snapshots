import SnapshotTesting
import SwiftUI
import XCTest
import UIKit

extension SnapshotTest {
    /// Snapshot specific layout
    /// - Parameters:
    ///   - view: View to snapshot
    ///   - testDynamicSize: Whether to test different dynamic type sizes
    ///   - layout: SwiftUI layout to use for snapshot (e.g. .device, .sizeThatFits)
    ///   - record: Whether to record new reference images
    ///   - wait: Time to wait before taking snapshot
    ///   - displayScale: Display scale to be used for snapshots, if `nil` uses value from ``init(devices:record:displayScale:contentSizes:colorSchemes:)``
    ///   - line: Source code line number
    ///   - file: Source code file path
    ///   - testName: Name of the test function
    ///   - precision: Precision for snapshot comparison
    ///   - nameAddition: Optional addition to snapshot name
    @MainActor
    public func layout<View: SwiftUI.View>(
        _ view: View,
        testDynamicSize: Bool = true,
        layout: SwiftUISnapshotLayout,
        record: Bool? = nil,
        wait: TimeInterval = 0,
        displayScale: CGFloat? = nil,
        drawHierarchyInKeyWindow: Bool? = nil,
        line: UInt = #line,
        file: StaticString = #filePath,
        testName: String = #function,
        precision: Double = 1.0,
        nameAddition: String? = nil
    ) {
        let drawHierarchyInKeyWindow = drawHierarchyInKeyWindow ?? self.drawHierarchyInKeyWindow

        if colorSchemes.count > 1 || contrasts.count > 1 {
            assertColorSchemes(
                view,
                record: record,
                wait: wait,
                precision: precision,
                layout: layout,
                drawHierarchyInKeyWindow: drawHierarchyInKeyWindow,
                displayScale: displayScale,
                file: file,
                testName: testName,
                line: line,
                nameAddition: nameAddition
            )
        }

        assertDynamicTypes(
            view,
            testDynamicSize: testDynamicSize,
            record: record,
            wait: wait,
            precision: precision,
            layout: layout,
            drawHierarchyInKeyWindow: drawHierarchyInKeyWindow,
            displayScale: displayScale,
            file: file,
            testName: testName,
            line: line,
            nameAddition: nameAddition
        )
    }

    /// Snapshot design component using sizeThatFits layout
    /// - Parameters:
    ///   - view: View to snapshot
    ///   - testDynamicSize: Whether to test different dynamic type sizes
    ///   - record: Whether to record new reference images
    ///   - wait: Time to wait before taking snapshot
    ///   - displayScale: Display scale to be used for snapshots, if `nil` uses value from ``init(devices:record:displayScale:contentSizes:colorSchemes:)``
    ///   - line: Source code line number
    ///   - file: Source code file path
    ///   - testName: Name of the test function
    ///   - precision: Precision for snapshot comparison
    ///   - nameAddition: Optional addition to snapshot name
    @MainActor
    public func component<View: SwiftUI.View>(
        _ view: View,
        testDynamicSize: Bool = true,
        record: Bool? = nil,
        wait: TimeInterval = 0,
        displayScale: CGFloat? = nil,
        drawHierarchyInKeyWindow: Bool? = nil,
        line: UInt = #line,
        file: StaticString = #filePath,
        testName: String = #function,
        precision: Double = 1.0,
        nameAddition: String? = nil
    ) {
        assertUIVariants(
            view,
            testDynamicSize: testDynamicSize,
            record: record,
            wait: wait,
            precision: precision,
            drawHierarchyInKeyWindow: drawHierarchyInKeyWindow ?? self.drawHierarchyInKeyWindow,
            displayScale: displayScale,
            file: file,
            testName: testName,
            line: line,
            nameAddition: nameAddition
        )
    }

    /// Snapshot from all devices
    /// - Parameters:
    ///   - view: View to snapshot
    ///   - testDynamicSize: Whether to test different dynamic type sizes
    ///   - record: Whether to record new reference images
    ///   - wait: Time to wait before taking snapshot
    ///   - scrollViewMultiplier: If set, adds a long snapshot of first device with height multiplied by this value
    ///   - displayScale: Display scale to be used for snapshots, if `nil` uses value from ``init(devices:record:displayScale:contentSizes:colorSchemes:)``
    ///   - line: Source code line number
    ///   - file: Source code file path
    ///   - testName: Name of the test function
    ///   - precision: Precision for snapshot comparison
    ///   - nameAddition: Optional addition to snapshot name
    @MainActor
    public func devices<View: SwiftUI.View>(
        _ view: View,
        testDynamicSize: Bool = true,
        record: Bool? = nil,
        wait: TimeInterval = 0,
        scrollViewMultiplier: Double? = nil,
        displayScale: CGFloat? = nil,
        drawHierarchyInKeyWindow: Bool? = nil,
        line: UInt = #line,
        file: StaticString = #filePath,
        testName: String = #function,
        precision: Double = 1.0,
        nameAddition: String? = nil
    ) {
        let drawHierarchyInKeyWindow = drawHierarchyInKeyWindow ?? self.drawHierarchyInKeyWindow

        assertDevices(
            view,
            testDynamicSize: testDynamicSize,
            record: record,
            scrollViewMultiplier: scrollViewMultiplier,
            wait: wait,
            precision: precision,
            drawHierarchyInKeyWindow: drawHierarchyInKeyWindow,
            displayScale: displayScale,
            file: file,
            testName: testName,
            line: line,
            nameAddition: nameAddition
        )
    }

    /// Snapshot from one device
    /// - Parameters:
    ///   - view: View to snapshot
    ///   - testDynamicSize: Whether to test different dynamic type sizes
    ///   - device: Device configuration to use for snapshot
    ///   - record: Whether to record new reference images
    ///   - wait: Time to wait before taking snapshot
    ///   - scrollViewMultiplier: If set, uses a long snapshot of device with height multiplied by this value
    ///   - displayScale: Display scale to be used for snapshots, if `nil` uses value from ``init(devices:record:displayScale:contentSizes:colorSchemes:)``
    ///   - line: Source code line number
    ///   - file: Source code file path
    ///   - testName: Name of the test function
    ///   - precision: Precision for snapshot comparison
    ///   - nameAddition: Optional addition to snapshot name
    @MainActor
    public func device<View: SwiftUI.View>(
        _ view: View,
        testDynamicSize: Bool = true,
        device: SnapshotDevice,
        record: Bool? = nil,
        wait: TimeInterval = 0,
        scrollViewMultiplier: Double? = nil,
        displayScale: CGFloat? = nil,
        drawHierarchyInKeyWindow: Bool? = nil,
        line: UInt = #line,
        file: StaticString = #filePath,
        testName: String = #function,
        precision: Double = 1.0,
        nameAddition: String? = nil
    ) {
        let device: SnapshotDevice = if let scrollViewMultiplier {
            .snapshotLongDevice(scrollViewMultiplier, device: device)
        } else {
            device
        }

        assertDevice(
            view,
            testDynamicSize: testDynamicSize,
            device: device,
            record: record,
            wait: wait,
            precision: precision,
            drawHierarchyInKeyWindow: drawHierarchyInKeyWindow ?? self.drawHierarchyInKeyWindow,
            displayScale: displayScale,
            file: file,
            testName: testName,
            line: line,
            nameAddition: nameAddition
        )
    }

    @MainActor
    private func assertDevices<View: SwiftUI.View>(
        _ view: View,
        testDynamicSize: Bool,
        record: Bool?,
        scrollViewMultiplier: Double?,
        wait: TimeInterval,
        precision: Double,
        drawHierarchyInKeyWindow: Bool,
        displayScale: CGFloat?,
        file: StaticString,
        testName: String,
        line: UInt,
        nameAddition: String?
    ) {
        let devices: [SnapshotDevice] = if let scrollViewMultiplier {
            devices + [SnapshotDevice.snapshotLongDevice(scrollViewMultiplier, device: devices.first)]
        } else {
            devices
        }

        devices.forEach { device in
            assertDevice(
                view,
                testDynamicSize: testDynamicSize,
                device: device,
                record: record,
                wait: wait,
                precision: precision,
                drawHierarchyInKeyWindow: drawHierarchyInKeyWindow,
                displayScale: displayScale,
                file: file,
                testName: testName,
                line: line,
                nameAddition: nameAddition
            )
        }
    }

    @MainActor
    private func assertDevice<View: SwiftUI.View>(
        _ view: View,
        testDynamicSize: Bool,
        device: SnapshotDevice,
        record: Bool?,
        wait: TimeInterval,
        precision: Double,
        drawHierarchyInKeyWindow: Bool,
        displayScale: CGFloat?,
        file: StaticString,
        testName: String,
        line: UInt,
        nameAddition: String?
    ) {
        if colorSchemes.count > 1 || contrasts.count > 1 {
            assertColorSchemes(
                view,
                record: record,
                wait: wait,
                precision: precision,
                layout: device.layout,
                drawHierarchyInKeyWindow: drawHierarchyInKeyWindow,
                deviceName: device.name,
                displayScale: displayScale,
                file: file,
                testName: testName,
                line: line,
                nameAddition: nameAddition
            )
        }

        assertDynamicTypes(
            view,
            testDynamicSize: testDynamicSize,
            record: record,
            wait: wait,
            precision: precision,
            layout: device.layout,
            drawHierarchyInKeyWindow: drawHierarchyInKeyWindow,
            deviceName: device.name,
            displayScale: displayScale,
            file: file,
            testName: testName,
            line: line,
            nameAddition: nameAddition
        )
    }

    @MainActor
    private func assertDynamicTypes<View: SwiftUI.View>(
        _ view: View,
        testDynamicSize: Bool,
        record: Bool?,
        wait: TimeInterval,
        precision: Double,
        layout: SwiftUISnapshotLayout,
        drawHierarchyInKeyWindow: Bool,
        deviceName: String = "",
        displayScale scaleParam: CGFloat?,
        file: StaticString,
        testName: String,
        line: UInt,
        nameAddition: String?
    ) {
        let sizes: any Collection<SnapshotContentSize> = if testDynamicSize {
            contentSizes
        } else {
            [.large]
        }

        sizes.forEach { contentSize in
            let strategy = Snapshotting<View, UIImage>.keyWindowAwareImage(
                perceptualPrecision: perceptualPrecision,
                drawHierarchyInKeyWindow: drawHierarchyInKeyWindow,
                layout: layout,
                traits: .init(traitsFrom: [
                    .init(preferredContentSizeCategory: contentSize.uiContentSizeCategory),
                    .init(userInterfaceStyle: colorSchemes.first?.uiUserInterfaceStyle ?? .light),
                    .init(accessibilityContrast: contrasts.first?.uiAccessibilityContrast ?? .normal),
                    (scaleParam ?? displayScale).map { .init(displayScale: $0) },
                ].compactMap { $0 })
            )

            assertAny(
                view,
                record: record,
                wait: wait,
                precision: precision,
                strategy: strategy,
                deviceName: deviceName,
                name: contentSize.name,
                nameAddition: nameAddition,
                file: file,
                testName: testName,
                line: line
            )
        }
    }

    @MainActor
    private func assertColorSchemes<View: SwiftUI.View>(
        _ view: View,
        record: Bool?,
        wait: TimeInterval,
        precision: Double,
        layout: SwiftUISnapshotLayout,
        drawHierarchyInKeyWindow: Bool,
        deviceName: String = "",
        displayScale scaleParam: CGFloat?,
        file: StaticString,
        testName: String,
        line: UInt,
        nameAddition: String?
    ) {
        colorSchemes.forEach { interfaceStyle in
            contrasts.forEach { contrast in
                let strategy = Snapshotting<View, UIImage>.keyWindowAwareImage(
                perceptualPrecision: perceptualPrecision,
                    drawHierarchyInKeyWindow: drawHierarchyInKeyWindow,
                    layout: layout,
                    traits: .init(traitsFrom: [
                        .init(userInterfaceStyle: interfaceStyle.uiUserInterfaceStyle),
                        .init(accessibilityContrast: contrast.uiAccessibilityContrast),
                        (scaleParam ?? displayScale).map { .init(displayScale: $0) },
                    ].compactMap { $0 })
                )

                assertAny(
                    view,
                    record: record,
                    wait: wait,
                    precision: precision,
                    strategy: strategy,
                    deviceName: deviceName,
                    name: appearanceName(colorScheme: interfaceStyle, contrast: contrast),
                    nameAddition: nameAddition,
                    file: file,
                    testName: testName,
                    line: line
                )
            }
        }
    }

    @MainActor
    private func assertUIVariants<View: SwiftUI.View>(
        _ view: View,
        testDynamicSize: Bool,
        record: Bool?,
        wait: TimeInterval,
        precision: Double,
        drawHierarchyInKeyWindow: Bool,
        displayScale scaleParam: CGFloat?,
        file: StaticString,
        testName: String,
        line: UInt,
        nameAddition: String?
    ) {
        typealias FixedDynamicView = ModifiedContent<ModifiedContent<View, _EnvironmentKeyWritingModifier<DynamicTypeSize>>, _FixedSizeLayout>

        let sizes: [(DynamicTypeSize, String)] = if testDynamicSize {
            swiftUIContentSizes
        } else {
            [(.large, "sizeL")]
        }

        let strategy = Snapshotting<FixedDynamicView, UIImage>.keyWindowAwareImage(
            perceptualPrecision: perceptualPrecision,
            drawHierarchyInKeyWindow: drawHierarchyInKeyWindow,
            layout: .sizeThatFits,
            traits: .init(
                traitsFrom: [
                    (scaleParam ?? displayScale).map { .init(displayScale: $0) },
                    .init(userInterfaceStyle: colorSchemes.first?.uiUserInterfaceStyle ?? .light),
                    .init(accessibilityContrast: contrasts.first?.uiAccessibilityContrast ?? .normal)
                ].compactMap { $0 }
            )
        )

        sizes.forEach { contentSize, name in
            // Fixed size is needed for view to layout to the whole view
            // swiftlint:disable:next force_cast
            let viewFixedSize = view.dynamicTypeSize(contentSize).fixedSize() as! FixedDynamicView

            assertAny(
                viewFixedSize,
                record: record,
                wait: wait,
                precision: precision,
                strategy: strategy,
                deviceName: "",
                name: name,
                nameAddition: nameAddition,
                file: file,
                testName: testName,
                line: line
            )
        }
    }

    private var swiftUIContentSizes: [(DynamicTypeSize, String)] {
        contentSizes.map { size in
            switch size {
            case .accessibilityExtraExtraExtraLarge: (.accessibility5, size.name)
            case .accessibilityExtraExtraLarge: (.accessibility4, size.name)
            case .accessibilityExtraLarge: (.accessibility3, size.name)
            case .accessibilityLarge: (.accessibility2, size.name)
            case .accessibilityMedium: (.accessibility1, size.name)
            case .extraExtraExtraLarge: (.xxxLarge, size.name)
            case .extraExtraLarge: (.xxLarge, size.name)
            case .extraLarge: (.xLarge, size.name)
            case .extraSmall: (.small, size.name)
            case .large: (.large, size.name)
            case .medium: (.medium, size.name)
            case .small: (.small, size.name)
            default: (.medium, size.name)
            }
        }
    }
}

extension SnapshotTest {
    /// A host app made for snapshot tests sets this Info.plist key to `true`,
    /// so that snapshots draw in a window of its scene, see ``Snapshotting/keyWindowAwareImage(perceptualPrecision:drawHierarchyInKeyWindow:layout:traits:)``.
    public static let hostSceneInfoKey = "AckeeSnapshotsRendersInHostScene"
}

/// The key window draws a view that is longer than this, in pixels at the screen scale, as a fully transparent image.
private let keyWindowMaxPixelLength: CGFloat = 8_192

/// Liquid Glass changes its image once, approximately half a second after the view goes into a window.
/// After that, the image stays the same.
private let glassSettleTime: TimeInterval = 0.75

extension Snapshotting where Value: SwiftUI.View, Format == UIImage {
    /// Compares the images with `perceptualPrecision` when it is less than 1.
    @MainActor
    static func keyWindowAwareImage(
        perceptualPrecision: Float,
        drawHierarchyInKeyWindow: Bool,
        layout: SwiftUISnapshotLayout,
        traits: UITraitCollection
    ) -> Snapshotting {
        let strategy = keyWindowAwareImage(drawHierarchyInKeyWindow: drawHierarchyInKeyWindow, layout: layout, traits: traits)

        guard perceptualPrecision < 1 else {
            return strategy
        }

        return Snapshotting(
            pathExtension: strategy.pathExtension,
            diffing: .image(perceptualPrecision: perceptualPrecision, scale: traits.displayScale),
            asyncSnapshot: strategy.snapshot
        )
    }

    /// In key-window mode, swift-snapshot-testing draws in the host's real window and ignores the safe area of the device config.
    /// The hosting controller then gets the config safe area as its additional safe area.
    ///
    /// The key window also draws a fractional view size with a semi-transparent edge,
    /// so in key-window mode the view size is rounded up to whole points.
    ///
    /// A view that is too long for the key window is drawn with `render(in:)`, as without key-window mode.
    ///
    /// A host app that sets ``SnapshotTest/hostSceneInfoKey`` in its Info.plist
    /// gets the view drawn in a window of its scene, see ``sceneWindowImage(scene:layout:traits:drawsHierarchy:)``.
    @MainActor
    private static func keyWindowAwareImage(
        drawHierarchyInKeyWindow: Bool,
        layout: SwiftUISnapshotLayout,
        traits: UITraitCollection
    ) -> Snapshotting {
        if
            Bundle.main.object(forInfoDictionaryKey: SnapshotTest.hostSceneInfoKey) as? Bool == true,
            let scene = UIApplication.shared.connectedScenes.compactMap({ $0 as? UIWindowScene }).first
        {
            return sceneWindowImage(scene: scene, layout: layout, traits: traits, drawsHierarchy: drawHierarchyInKeyWindow)
        }

        guard drawHierarchyInKeyWindow else {
            return .image(drawHierarchyInKeyWindow: false, layout: layout, traits: traits)
        }

        switch layout {
        case var .device(config):
            config.size = config.size.map(roundedUp)

            guard fitsKeyWindow(config.size ?? .zero) else {
                return .image(drawHierarchyInKeyWindow: false, layout: .device(config: config), traits: traits)
            }

            guard config.safeArea != .zero else {
                return .image(drawHierarchyInKeyWindow: true, layout: .device(config: config), traits: traits)
            }

            return Snapshotting<UIViewController, UIImage>
                .image(on: config, drawHierarchyInKeyWindow: true, traits: traits)
                .pullback { view in
                    MainActor.assumeIsolated {
                        let controller = UIHostingController(rootView: view)
                        controller.additionalSafeAreaInsets = config.safeArea
                        return controller
                    }
                }

        case let .fixed(width, height):
            let size = roundedUp(CGSize(width: width, height: height))

            return .image(
                drawHierarchyInKeyWindow: fitsKeyWindow(size),
                layout: .fixed(width: size.width, height: size.height),
                traits: traits
            )

        case .sizeThatFits:
            let keyWindowImage = Snapshotting<UIViewController, UIImage>.image(drawHierarchyInKeyWindow: true, traits: traits)
            let renderedImage = Snapshotting<UIViewController, UIImage>.image(drawHierarchyInKeyWindow: false, traits: traits)

            return Snapshotting(pathExtension: keyWindowImage.pathExtension, diffing: keyWindowImage.diffing) { view in
                let (controller, fits) = MainActor.assumeIsolated {
                    let controller = UIHostingController(rootView: view)
                    let size = roundedUp(controller.sizeThatFits(in: .zero))
                    controller.view.frame.size = size
                    return (controller, fitsKeyWindow(size))
                }

                return fits ? keyWindowImage.snapshot(controller) : renderedImage.snapshot(controller)
            }
        }
    }

    /// In a host app, swift-snapshot-testing draws with `render(in:)` in a window without a window scene.
    /// UIKit lays out such a window differently from a test without a host app:
    /// for example, a navigation bar gets a large title.
    /// A window of the host scene with a zero safe area keeps the layout of a test without a host app,
    /// and the hosting controller gets the safe area of the device config.
    /// The host app must hide the status bar, because a visible status bar adds to the safe area.
    ///
    /// With `drawsHierarchy`, the window draws the view after Liquid Glass gets its final image.
    /// The size is rounded up to whole points, and a view that is too long is drawn with `render(in:)`.
    @MainActor
    private static func sceneWindowImage(
        scene: UIWindowScene,
        layout: SwiftUISnapshotLayout,
        traits: UITraitCollection,
        drawsHierarchy: Bool
    ) -> Snapshotting {
        let config: ViewImageConfig = switch layout {
        case let .device(config): config
        case let .fixed(width, height): .init(safeArea: .zero, size: CGSize(width: width, height: height), traits: traits)
        case .sizeThatFits: .init(safeArea: .zero, size: nil, traits: traits)
        }

        return SimplySnapshotting.image(scale: traits.displayScale).asyncPullback { view in
            Async { callback in
                MainActor.assumeIsolated {
                    let controller = UIHostingController(rootView: view)
                    let fittingSize = config.size ?? controller.sizeThatFits(in: .zero)
                    let drawsHierarchy = drawsHierarchy && fitsKeyWindow(roundedUp(fittingSize))
                    let window = SceneSnapshotWindow(
                        scene: scene,
                        controller: controller,
                        size: drawsHierarchy ? roundedUp(fittingSize) : fittingSize,
                        safeArea: config.safeArea,
                        traits: UITraitCollection(traitsFrom: [config.traits, traits])
                    )

                    guard drawsHierarchy else {
                        callback(window.image(rendererTraits: traits, drawsHierarchy: false))
                        return
                    }

                    // The test waits for the snapshot inside a main queue job, so only the run loop can fire the wait.
                    nonisolated(unsafe) let callback = callback
                    Timer.scheduledTimer(withTimeInterval: glassSettleTime, repeats: false) { _ in
                        MainActor.assumeIsolated {
                            callback(window.image(rendererTraits: traits, drawsHierarchy: true))
                        }
                    }
                }
            }
        }
    }

    @MainActor
    private static func fitsKeyWindow(_ size: CGSize) -> Bool {
        let screenScale = UIApplication.shared.connectedScenes
            .compactMap { ($0 as? UIWindowScene)?.screen.scale }
            .max() ?? 1

        return max(size.width, size.height) * screenScale <= keyWindowMaxPixelLength
    }

    private static func roundedUp(_ size: CGSize) -> CGSize {
        CGSize(width: size.width.rounded(.up), height: size.height.rounded(.up))
    }
}

/// Lays the controller out as swift-snapshot-testing does for its snapshots,
/// but in a window of the host scene.
@MainActor
private final class SceneSnapshotWindow {
    private let window: ZeroSafeAreaWindow
    private let rootController = UIViewController()
    private let controller: UIViewController

    init(scene: UIWindowScene, controller: UIViewController, size: CGSize, safeArea: UIEdgeInsets, traits: UITraitCollection) {
        self.controller = controller
        window = ZeroSafeAreaWindow(windowScene: scene)
        window.frame = CGRect(origin: .zero, size: size)
        window.isHidden = false

        rootController.view.backgroundColor = .clear
        rootController.view.frame = window.frame
        rootController.preferredContentSize = window.frame.size

        controller.additionalSafeAreaInsets = safeArea
        controller.view.frame = rootController.view.frame
        controller.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        rootController.view.addSubview(controller.view)
        rootController.addChild(controller)
        rootController.setOverrideTraitCollection(traits, forChild: controller)
        controller.didMove(toParent: rootController)

        window.rootViewController = rootController
        rootController.beginAppearanceTransition(true, animated: false)
        rootController.endAppearanceTransition()
        rootController.view.setNeedsLayout()
        rootController.view.layoutIfNeeded()
        controller.view.setNeedsLayout()
        controller.view.layoutIfNeeded()
    }

    /// Draws the controller and removes it from the window.
    ///
    /// The window draws its hierarchy in the extended range, which gives a 16-bit Display P3 image.
    /// swift-snapshot-testing compares `perceptualPrecision` correctly only for standard-range images.
    func image(rendererTraits: UITraitCollection, drawsHierarchy: Bool) -> UIImage {
        let view: UIView = controller.view
        let format = UIGraphicsImageRendererFormat(for: rendererTraits)
        if drawsHierarchy {
            format.preferredRange = .standard
        }

        let image = UIGraphicsImageRenderer(bounds: view.bounds, format: format).image { context in
            if drawsHierarchy {
                view.drawHierarchy(in: view.bounds, afterScreenUpdates: true)
            } else {
                view.layer.render(in: context.cgContext)
            }
        }

        rootController.beginAppearanceTransition(false, animated: false)
        controller.willMove(toParent: nil)
        controller.view.removeFromSuperview()
        controller.removeFromParent()
        controller.didMove(toParent: nil)
        rootController.endAppearanceTransition()
        window.rootViewController = nil
        window.isHidden = true

        return image
    }
}

/// The device config gives the safe area to the hosting controller, so the window must not add its own.
private final class ZeroSafeAreaWindow: UIWindow {
    override var safeAreaInsets: UIEdgeInsets {
        .zero
    }
}
