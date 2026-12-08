//
//  ActivityShareSheet.swift
//  IntelSDKSampleApp
//
//  Copyright 2026 Omnissa, LLC.
//  SPDX-License-Identifier: BSD-2-Clause
//

import SwiftUI
import UIKit

/// A file URL wrapper so a share sheet can be presented with `.sheet(item:)`.
struct ShareableFile: Identifiable {
    let id = UUID()
    let url: URL
}

/// SwiftUI wrapper around `UIActivityViewController` (Mail, Files, AirDrop, ...).
struct ActivityShareSheet: UIViewControllerRepresentable {

    let items: [Any]

    /// Called when the sheet finishes. `completed` is true if the user actually shared/saved.
    var onFinish: (_ completed: Bool) -> Void = { _ in }

    func makeUIViewController(context: Context) -> UIActivityViewController {
        let controller = UIActivityViewController(activityItems: self.items, applicationActivities: nil)
        controller.completionWithItemsHandler = { _, completed, _, _ in
            self.onFinish(completed)
        }
        return controller
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}
