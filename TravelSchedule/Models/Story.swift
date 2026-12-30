//
//  Story.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 14.12.2026.
//

import UIKit

struct Story {
    let id: Int
    var backgroundImage: UIImage
    var previewImage: UIImage
    var titleText: String
    var bodyText: String
    var isViewed: Bool = false
}

extension Story: Identifiable {}
