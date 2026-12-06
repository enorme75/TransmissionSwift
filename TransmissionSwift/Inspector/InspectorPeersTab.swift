// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at https://mozilla.org/MPL/2.0/.

import SwiftUI
import TransmissionCore
import TransmissionTestSupport

/// Read-only table of connected peers. Columns resize, reorder and show/hide
/// like the main torrent table; the layout persists across launches.
struct InspectorPeersTab: View {
    let torrent: Torrent

    @Environment(GeoIPStore.self) private var geoip

    var body: some View {
        PeersTableRepresentable(peers: torrent.peers, countryCodes: geoip.codes)
            .task(id: torrent.peers.map(\.ipAddress)) {
                await geoip.resolve(torrent.peers)
            }
            .overlay {
                if torrent.peers.isEmpty {
                    ContentUnavailableView(
                        String(localized: .Inspector.peersEmptyTitle),
                        systemImage: "person.2.slash",
                        description: Text(String(localized: .Inspector.peersEmptyMessage))
                    )
                }
            }
    }
}

#Preview {
    InspectorPeersTab(torrent: Torrent.samples[4])
        .frame(width: 322, height: 400)
}
