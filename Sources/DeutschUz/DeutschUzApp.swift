import SwiftUI

@main
public struct DeutschUzApp: App {
    @State private var store = AppStore()

    public init() {}

    public var body: some Scene {
        WindowGroup {
            MainContentView()
                .environment(store)
        }
        #if os(macOS)
        .defaultSize(width: 980, height: 680)
        #endif
    }
}
