// Add folders to System Settings > Spotlight > Search Privacy. Spotlight and
// Finder searches skip their contents. Missing folders are created, and
// existing exclusions are left in place.
//
// swift spotlight/exclude-developer.swift ~/Developer "$HOME/Build Cache"

import Foundation

let folders = Array(CommandLine.arguments.dropFirst())
let usage = "Usage: swift spotlight/exclude-developer.swift DIRECTORY [DIRECTORY ...]"

func fail(_ reason: String) -> Never {
    fputs("Spotlight: \(reason)\n", stderr)
    exit(1)
}

if folders == ["--help"] || folders == ["-h"] {
    print(usage)
    print("Adds folders to Spotlight Search Privacy and creates missing directories.")
    exit(0)
}

guard !folders.isEmpty, !folders.contains(where: { $0.isEmpty || $0.hasPrefix("-") }) else {
    fail(usage)
}

func prepareFolder(_ folder: String) -> String {
    let path = (folder as NSString).expandingTildeInPath
    guard !path.hasPrefix("~") else { fail("cannot expand \(folder)") }

    do {
        try FileManager.default.createDirectory(atPath: path, withIntermediateDirectories: true)
    } catch {
        fail("cannot create \(path): \(error.localizedDescription)")
    }

    // Resolve links after creation so different spellings of a folder match
    // the same entry in Spotlight's list.
    guard let resolved = realpath(path, nil) else { fail("cannot resolve \(path)") }
    defer { free(resolved) }
    return String(cString: resolved)
}

// mdutil controls entire volumes. Resolve the private per-folder functions at
// runtime so we can report a useful error if macOS stops exporting them.
guard let framework = dlopen("/System/Library/Frameworks/CoreServices.framework/CoreServices", RTLD_NOW),
      let copyList = dlsym(framework, "_MDCopyExclusionList"),
      let setEntry = dlsym(framework, "_MDSetExclusion") else {
    fail("API unavailable. Add the folders in System Settings > Spotlight > Search Privacy.")
}

typealias CopyList = @convention(c) () -> Unmanaged<CFTypeRef>?
typealias SetEntry = @convention(c) (CFString, UInt8) -> Int32
let copyExclusions = unsafeBitCast(copyList, to: CopyList.self)
let setExclusion = unsafeBitCast(setEntry, to: SetEntry.self)

func exclusions(including addedPath: String? = nil) -> [String] {
    // While saving a change, Spotlight may briefly return nil or the old list.
    for attempt in 0..<20 {
        if attempt > 0 { Thread.sleep(forTimeInterval: 0.1) }
        guard let list = copyExclusions()?.takeRetainedValue() else { continue }
        guard let paths = list as? [String] else { fail("unexpected Search Privacy list format") }
        if let addedPath, !paths.contains(addedPath) { continue }
        return paths
    }
    if let addedPath { fail("could not verify the exclusion for \(addedPath)") }

    // The initial read only skips duplicates. If unavailable, add one path at
    // a time and require a successful readback before continuing.
    return []
}

var excluded = exclusions()
// Check every directory before changing Spotlight.
let paths = folders.map(prepareFolder)
for path in paths where !excluded.contains(path) {
    let status = setExclusion(path as CFString, 1)
    guard status == 0 else {
        fail("could not exclude \(path) (status \(status)). Check System Settings > Spotlight > Search Privacy.")
    }
    excluded = exclusions(including: path)
    print("Spotlight: excluded \(path)")
}
