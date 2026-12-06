// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at https://mozilla.org/MPL/2.0/.

import Testing
import TransmissionCore

@testable import TransmissionSwift

/// The double-click behaviour: open the inspector on the clicked torrent,
/// collapse it when that torrent is the one already shown.
@Suite("Inspector double-click toggle")
struct InspectorToggleTests {
    @Test func doubleClickOnTheShownTorrentCollapses() {
        #expect(
            InspectorDoubleClick.isVisible(
                currentlyVisible: true, inspectedTorrentID: 7, clickedID: 7) == false)
    }

    @Test func doubleClickOnAnotherTorrentKeepsItOpen() {
        #expect(
            InspectorDoubleClick.isVisible(
                currentlyVisible: true, inspectedTorrentID: 7, clickedID: 9) == true)
    }

    @Test func doubleClickWhileCollapsedOpens() {
        #expect(
            InspectorDoubleClick.isVisible(
                currentlyVisible: false, inspectedTorrentID: nil, clickedID: 9) == true)
        // Even when the collapsed inspector still remembers its last torrent.
        #expect(
            InspectorDoubleClick.isVisible(
                currentlyVisible: false, inspectedTorrentID: 7, clickedID: 7) == true)
    }

    @Test func openInspectorWithoutDetailYetStaysOpen() {
        // The detail fetch hasn't landed: a repeated double-click re-asserts
        // visible rather than collapsing on a torrent it cannot identify.
        #expect(
            InspectorDoubleClick.isVisible(
                currentlyVisible: true, inspectedTorrentID: nil, clickedID: 7) == true)
    }
}
