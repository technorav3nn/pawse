import SwiftUI

enum SidebarItem {
    case record
    case settings

    var title: String {
        switch self {
        case .record: "Record"
        case .settings: "Settings"
        }
    }

    var systemImage: String {
        switch self {
        case .record: "record.circle"
        case .settings: "gear"
        }
    }
}

struct ContentView: View {
    @State private var selection: SidebarItem? = .record
    @State private var columnVisibility: NavigationSplitViewVisibility = .all

    var body: some View {
        NavigationSplitView(columnVisibility: $columnVisibility) {
            List(selection: $selection) {
                row(.record)
                row(.settings)
            }
            .scrollContentBackground(.hidden)
            .background(Color.Mocha.mantle)
            .navigationSplitViewColumnWidth(min: 180, ideal: 200)
            .toolbar(removing: .sidebarToggle)
        } detail: {
            Group {
                switch selection {
                case .record: RecordView()
                case .settings: SettingsView()
                case nil: Text("???")
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.Mocha.base)
        }
        .toolbar {
            ToolbarItem(placement: .navigation) {
                Button {
                    withAnimation {
                        columnVisibility = columnVisibility == .detailOnly ? .all : .detailOnly
                    }
                } label: {
                    Image(systemName: "sidebar.left")
                        .foregroundStyle(Color.Mocha.mauve)
                }
                .help("toggle sidebar")
            }
        }
    }

    func row(_ item: SidebarItem) -> some View {
        Label {
            Text(item.title)
                .foregroundStyle(Color.Mocha.text)
        } icon: {
            Image(systemName: item.systemImage)
                .foregroundStyle(Color.Mocha.mauve)
        }
        .tag(item)
    }
}
