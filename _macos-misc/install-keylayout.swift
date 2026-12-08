#!/usr/bin/env swift

import Carbon
import Foundation

func getProperty<T>(_ src: TISInputSource, _ key: CFString) -> T? {
    guard let ptr = TISGetInputSourceProperty(src, key) else { return nil }
    return Unmanaged<AnyObject>.fromOpaque(ptr).takeUnretainedValue() as? T
}

func findEnabledSource(id: String) -> TISInputSource? {
    let filter = [kTISPropertyInputSourceID: id] as CFDictionary
    guard let list = TISCreateInputSourceList(filter, false)?.takeRetainedValue() as? [TISInputSource] else {
        return nil
    }
    return list.first
}

let filter = [
    kTISPropertyInputSourceCategory: kTISCategoryKeyboardInputSource!,
    kTISPropertyInputSourceIsSelectCapable: kCFBooleanTrue!
] as CFDictionary

let sources = TISCreateInputSourceList(filter, true).takeRetainedValue() as! [TISInputSource]

guard let src = sources.first(where: { getProperty($0, kTISPropertyLocalizedName) == "ME" }),
      let id: String = getProperty(src, kTISPropertyInputSourceID) else {
    print("Input source 'ME' not found")
    exit(1)
}

var enabledSrc = findEnabledSource(id: id)

if enabledSrc == nil {
    let enableStatus = TISEnableInputSource(src)
    guard enableStatus == noErr else {
        print("TISEnableInputSource failed: \(enableStatus)")
        exit(1)
    }

    print("Waiting for macOS prompt approval...")
    let deadline = Date(timeIntervalSinceNow: 60)
    while enabledSrc == nil && Date() < deadline {
        RunLoop.main.run(until: Date(timeIntervalSinceNow: 0.25))
        enabledSrc = findEnabledSource(id: id)
    }
}

guard let target = enabledSrc else {
    print("Timed out waiting for '\(id)' to be enabled")
    exit(1)
}

let selectStatus = TISSelectInputSource(target)
RunLoop.main.run(until: Date(timeIntervalSinceNow: 0.2))
print("id=\(id) selectStatus=\(selectStatus)")

