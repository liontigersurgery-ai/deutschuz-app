import SwiftUI

public struct MainContentView: View {
    @Environment(AppStore.self) private var store
    @State private var selectedTab: AppTab = .home

    public init() {}

    public var body: some View {
        #if os(macOS)
        NavigationSplitView {
            List(AppTab.allCases, selection: Binding(
                get: { selectedTab },
                set: { if let tab = $0 { selectedTab = tab } }
            )) { tab in
                Label(store.t(tab.rawValue), systemImage: tab.icon)
                    .tag(tab)
            }
            .navigationTitle("DeutschUz")
        } detail: {
            NavigationStack {
                detailView(for: selectedTab)
            }
        }
        #else
        TabView(selection: $selectedTab) {
            ForEach(AppTab.allCases) { tab in
                NavigationStack {
                    detailView(for: tab)
                }
                .tabItem {
                    Label(store.t(tab.rawValue), systemImage: tab.icon)
                }
                .tag(tab)
            }
        }
        #endif
    }

    @ViewBuilder
    private func detailView(for tab: AppTab) -> some View {
        switch tab {
        case .home:
            HomeView(selectedTab: $selectedTab)
        case .dictionary:
            DictionaryView()
        case .learn:
            FlashcardsView()
        case .grammar:
            GrammarView()
        case .profile:
            ProfileView()
        }
    }
}
