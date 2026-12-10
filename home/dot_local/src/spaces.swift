// spaces: switch macOS Spaces instantly, without the slide animation.
//   ctrl+left / ctrl+right  previous / next Space (replaces the native Mission Control shortcuts)
//   cmd-tab                 to an app whose windows are on another Space jumps there instantly
//   spaces left|right       one-shot switch from the shell (for testing)
// How: posts a synthetic trackpad Dock swipe with near-zero travel and a huge velocity, so the Dock
// commits the switch with nothing left to animate (technique from jurplel/InstantSpaceSwitcher).
// Needs Accessibility permission for ~/.local/bin/spaces (System Settings > Privacy & Security).
import AppKit
import Carbon.HIToolbox

// MARK: private CoreGraphics Spaces API
@_silgen_name("CGSMainConnectionID") func CGSMainConnectionID() -> Int32
@_silgen_name("CGSCopyManagedDisplaySpaces") func CGSCopyManagedDisplaySpaces(_ cid: Int32) -> CFArray
@_silgen_name("CGSCopySpacesForWindows") func CGSCopySpacesForWindows(_ cid: Int32, _ mask: Int32, _ windows: CFArray) -> CFArray
let cid = CGSMainConnectionID()

struct DisplaySpaces { let spaces: [UInt64]; let current: UInt64 }

func displays() -> [DisplaySpaces] {
    (CGSCopyManagedDisplaySpaces(cid) as? [[String: Any]] ?? []).compactMap { d in
        guard let list = d["Spaces"] as? [[String: Any]],
              let cur = (d["Current Space"] as? [String: Any])?["ManagedSpaceID"] as? UInt64 else { return nil }
        return DisplaySpaces(spaces: list.compactMap { $0["ManagedSpaceID"] as? UInt64 }, current: cur)
    }
}

// MARK: instant switch
enum Direction { case left, right }

func field(_ n: UInt32) -> CGEventField { CGEventField(rawValue: n)! }

func postSwipe(_ phase: Int64, _ dir: Direction, velocity: Double) {
    guard let ev = CGEvent(source: nil) else { return }
    let sign = dir == .right ? 1.0 : -1.0
    ev.setIntegerValueField(field(55), value: 30)                 // event type: Dock control
    ev.setIntegerValueField(field(110), value: 23)                // HID type: Dock swipe
    ev.setIntegerValueField(field(132), value: phase)             // 1 began, 2 changed, 4 ended
    ev.setIntegerValueField(field(123), value: 1)                 // horizontal motion
    ev.setDoubleValueField(field(124), value: sign * 0.000016)    // near-zero progress: nothing to animate
    ev.setDoubleValueField(field(129), value: sign * velocity)    // velocity x commits the switch
    ev.setDoubleValueField(field(130), value: sign * velocity)
    ev.post(tap: .cgSessionEventTap)
}

func log(_ msg: String) { FileHandle.standardError.write("\(Date()) \(msg)\n".data(using: .utf8)!) }

var lastSwitch = Date.distantPast

func switchSpace(_ dir: Direction, steps: Int = 1) {
    lastSwitch = Date()
    log("switch \(dir) x\(steps) trusted=\(AXIsProcessTrusted())")
    for _ in 0..<steps {
        for phase: Int64 in [1, 2, 4] { postSwipe(phase, dir, velocity: 2000 * Double(steps)) }
    }
}

// MARK: cmd-tab: follow the activated app to its Space
func followApp(_ app: NSRunningApplication) {
    // Our own switch activates the app on the new Space; following that would bounce back.
    guard Date().timeIntervalSince(lastSwitch) > 0.7 else { return }
    let pid = app.processIdentifier
    let info = CGWindowListCopyWindowInfo([.optionAll, .excludeDesktopElements], kCGNullWindowID) as? [[String: Any]] ?? []
    let windows = info.filter {
        ($0[kCGWindowOwnerPID as String] as? pid_t) == pid && ($0[kCGWindowLayer as String] as? Int) == 0
    }.compactMap { $0[kCGWindowNumber as String] as? UInt32 }
    guard !windows.isEmpty else { return }

    let all = displays()
    let currentSpaces = Set(all.map(\.current))
    var target: UInt64?
    for w in windows {
        let spaces = CGSCopySpacesForWindows(cid, 7, [w] as CFArray) as? [UInt64] ?? []
        if spaces.contains(where: currentSpaces.contains) { return }   // already visible here
        if target == nil { target = spaces.first }
    }
    guard let target, let display = all.first(where: { $0.spaces.contains(target) }),
          let from = display.spaces.firstIndex(of: display.current),
          let to = display.spaces.firstIndex(of: target) else { return }
    switchSpace(to > from ? .right : .left, steps: abs(to - from))
}

// MARK: hotkeys
var hotKeyRefs: [EventHotKeyRef?] = []

func registerHotKeys() {
    var spec = EventTypeSpec(eventClass: OSType(kEventClassKeyboard), eventKind: UInt32(kEventHotKeyPressed))
    InstallEventHandler(GetApplicationEventTarget(), { _, event, _ in
        var id = EventHotKeyID()
        GetEventParameter(event, EventParamName(kEventParamDirectObject), EventParamType(typeEventHotKeyID),
                          nil, MemoryLayout<EventHotKeyID>.size, nil, &id)
        switchSpace(id.id == 1 ? .left : .right)
        return noErr
    }, 1, &spec, nil, nil)
    for (id, key) in [(UInt32(1), kVK_LeftArrow), (UInt32(2), kVK_RightArrow)] {
        var ref: EventHotKeyRef?
        RegisterEventHotKey(UInt32(key), UInt32(controlKey), EventHotKeyID(signature: OSType(0x53504353), id: id),
                            GetApplicationEventTarget(), 0, &ref)
        hotKeyRefs.append(ref)
    }
}

// MARK: main
let args = CommandLine.arguments.dropFirst()
if let cmd = args.first {
    switch cmd {
    case "left": switchSpace(.left)
    case "right": switchSpace(.right)
    default: FileHandle.standardError.write("usage: spaces [left|right]\n".data(using: .utf8)!); exit(2)
    }
    exit(0)
}

if !AXIsProcessTrustedWithOptions([kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true] as CFDictionary) {
    FileHandle.standardError.write("spaces: grant Accessibility in System Settings, then restart\n".data(using: .utf8)!)
}
log("started trusted=\(AXIsProcessTrusted())")
let app = NSApplication.shared
app.setActivationPolicy(.prohibited)
registerHotKeys()
NSWorkspace.shared.notificationCenter.addObserver(forName: NSWorkspace.didActivateApplicationNotification,
                                                  object: nil, queue: .main) { note in
    if let a = note.userInfo?[NSWorkspace.applicationUserInfoKey] as? NSRunningApplication {
        // let the activation settle before checking where its windows are
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) { followApp(a) }
    }
}
app.run()
