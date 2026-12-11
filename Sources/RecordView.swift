import SwiftUI

struct RecordView: View {
    var body: some View {
        NavigationStack {
            List {
                Text("test 1")
                Text("test 2")
                Text("test 3")
                Text("test 4")
            }
            .scrollContentBackground(.hidden)
            .background(Color.Mocha.base)
            .navigationTitle("Items")
            .toolbar {
                ToolbarItem(placement: .principal) {
                    HStack(spacing: 6) {
                        Image(systemName: "info.circle")
                        Text("currently not recording!")
                            .font(.headline)
                    }
                    .foregroundStyle(Color.Mocha.mauve)
                }.sharedBackgroundVisibility(.hidden)
                ToolbarItem(placement: .primaryAction) {
                    Button("record", systemImage: "record.circle") {
                    }.foregroundStyle(Color.Mocha.mauve)

                }

            }
        }
    }
}
