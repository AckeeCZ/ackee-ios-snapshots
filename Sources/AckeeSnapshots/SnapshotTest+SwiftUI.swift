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
    /// so that `render(in:)` snapshots get the layout of a test without a host app.
    public static let hostSceneInfoKey = "AckeeSnapshotsRendersInHostScene"
}

/// The key window draws a view that is longer than this, in pixels at the screen scale, as a fully transparent image.
private let keyWindowMaxPixelLength: CGFloat = 8_192

extension Snapshotting where Value: SwiftUI.View, Format == UIImage {
    /// In key-window mode, swift-snapshot-testing draws in the host's real window and ignores the safe area of the device config.
    /// The hosting controller then gets the config safe area as its additional safe area.
    ///
    /// The key window also draws a fractional view size with a semi-transparent edge,
    /// so in key-window mode the view size is rounded up to whole points.
    ///
    /// A view that is too long for the key window is drawn with `render(in:)`, as without key-window mode.
    ///
    /// Without key-window mode, a host app that sets ``SnapshotTest/hostSceneInfoKey`` in its Info.plist
    /// gets the view drawn in a window of its scene, see ``sceneWindowImage(scene:layout:traits:)``.
    @MainActor
    static func keyWindowAwareImage(
        drawHierarchyInKeyWindow: Bool,
        layout: SwiftUISnapshotLayout,
        traits: UITraitCollection
    ) -> Snapshotting {
        guard drawHierarchyInKeyWindow else {
            guard
                Bundle.main.object(forInfoDictionaryKey: SnapshotTest.hostSceneInfoKey) as? Bool == true,
                let scene = UIApplication.shared.connectedScenes.compactMap({ $0 as? UIWindowScene }).first
            else {
                return .image(drawHierarchyInKeyWindow: false, layout: layout, traits: traits)
            }

            return sceneWindowImage(scene: scene, layout: layout, traits: traits)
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
    @MainActor
    private static func sceneWindowImage(
        scene: UIWindowScene,
        layout: SwiftUISnapshotLayout,
        traits: UITraitCollection
    ) -> Snapshotting {
        let config: ViewImageConfig = switch layout {
        case let .device(config): config
        case let .fixed(width, height): .init(safeArea: .zero, size: CGSize(width: width, height: height), traits: traits)
        case .sizeThatFits: .init(safeArea: .zero, size: nil, traits: traits)
        }

        return SimplySnapshotting.image(scale: traits.displayScale).asyncPullback { view in
            Async { callback in
                let image = MainActor.assumeIsolated {
                    let controller = UIHostingController(rootView: view)
                    let size = config.size ?? controller.sizeThatFits(in: .zero)
                    return renderedImage(
                        of: controller,
                        in: scene,
                        size: size,
                        safeArea: config.safeArea,
                        traits: UITraitCollection(traitsFrom: [config.traits, traits]),
                        rendererTraits: traits
                    )
                }
                callback(image)
            }
        }
    }

    /// Lays the controller out as swift-snapshot-testing does for `render(in:)`,
    /// but in a window of the host scene.
    @MainActor
    private static func renderedImage(
        of controller: UIViewController,
        in scene: UIWindowScene,
        size: CGSize,
        safeArea: UIEdgeInsets,
        traits: UITraitCollection,
        rendererTraits: UITraitCollection
    ) -> UIImage {
        let window = ZeroSafeAreaWindow(windowScene: scene)
        window.frame = CGRect(origin: .zero, size: size)
        window.isHidden = false

        let rootController = UIViewController()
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

        let image = UIGraphicsImageRenderer(bounds: controller.view.bounds, format: .init(for: rendererTraits)).image { context in
            controller.view.layer.render(in: context.cgContext)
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

/// The device config gives the safe area to the hosting controller, so the window must not add its own.
private final class ZeroSafeAreaWindow: UIWindow {
    override var safeAreaInsets: UIEdgeInsets {
        .zero
    }
}
