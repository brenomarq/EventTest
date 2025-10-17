//
//  Event.swift
//  EventTest
//
//  Created by Breno Marques on 15/10/25.
//

import Foundation

struct Event: Identifiable {
    let id: UUID = .init()
    let title: String
    let description: String
    let date: Date
}
