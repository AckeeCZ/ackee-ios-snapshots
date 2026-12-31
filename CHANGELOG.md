# Changelog

- please enter new entries in format, new entries on top

```
- <description> (#<PR_number>, kudos to @<author>)
```

## Next

- Add `perceptualPrecision` to `SnapshotTest`, so a configuration can accept small color differences in SwiftUI image snapshots while all pixels must still match
- Draw host-scene key-window snapshots in the standard color range, because swift-snapshot-testing compares `perceptualPrecision` correctly only for 8-bit sRGB images
- In a host app that sets `AckeeSnapshotsRendersInHostScene`, draw `drawHierarchyInKeyWindow` SwiftUI snapshots in a window of the host scene 0.75 s after the view goes into the window, because Liquid Glass changes its image approximately half a second after that
- Draw `render(in:)` SwiftUI snapshots in a window of the host scene when the host app sets `AckeeSnapshotsRendersInHostScene` in its Info.plist, because a window without a scene gets a different layout, for example a large navigation title
- Round the device size up to whole points in `drawHierarchyInKeyWindow` mode for SwiftUI snapshots, for example for long devices with a fractional height
- Draw views longer than 8192 px at the screen scale with `render(in:)` in `drawHierarchyInKeyWindow` mode, because the key window draws them fully transparent
- Round the view size up to whole points in `drawHierarchyInKeyWindow` mode for SwiftUI snapshots, so no edge pixel is semi-transparent
- Fix the device safe area in `drawHierarchyInKeyWindow` mode for SwiftUI snapshots

## 0.6.0

- Add configurable `contrasts` parameter for snapshotting in high contrast (#17, kudos to @leinhauplk)

## 0.5.0

- Add configurable `drawHierarchyInKeyWindow` parameter for UIView and SwiftUI snapshots (#16, kudos to @komkovla)
- Update the package to Swift 6.2 (#15, kudos to @dede64)
- Fix nameAddition parameter, which did not work (#15, kudos to @dede64)
- Fix colorScheme is not applied on size and component snapshots (#13, kudos to @komkovla)
- Fix counter not being reset between test cases (#12, kudos to @komkovla)

## 0.4.0

- Add UIKit support for snapshot testing (#11, kudos to @komkovla)
- Add comprehensive test suite with examples (#11, kudos to @komkovla)

## 0.3.0

- Add index to the snapshot to avoid name clash on multiple asserts in one test (#10, kudos to @komkovla)
- Add `displayScale` parameter to public assert functions (#9, kudos to @olejnjak)
- Fixes bug: Snapshot for one device doesn't respect scrollViewMultiplier (#7) (#8, kudos to @komkovla)

## 0.2.0

- Adds orientation customizability for SnapshotDevice (#5, kudos to @nadvitek)
- Adds testDynamicSize parameter, which allows to control capturing dynamic size screenshots (#4, kudos to @babacros)

