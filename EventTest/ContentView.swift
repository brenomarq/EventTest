//
//  ContentView.swift
//  EventTest
//
//  Created by Breno Marques on 15/10/25.
//

import SwiftUI
import EventKit

struct ContentView: View {
    @State private var showAlert: Bool = false
    @State private var alertTitle: String = ""
    @State private var alertMessage: String = ""
    
    let events: [Event] = [
        Event(title: "Mike's Birthday", description: "A special date", date: Date() + 86400 * 5),
        Event(title: "War of Roses", description: "A very bloody conflict", date: Date())
    ]
    
    let formatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd LLL YYYY"
        return formatter
    }()
    
    var body: some View {
        List {
            ForEach(events) { event in
                Button {
                    requestCalendarPermission(event)
                } label: {
                    HStack {
                        Text("\(formatter.string(from: event.date))")
                        Text(event.title)
                            .font(.headline)
                    }
                }
            }
        }
        .alert(isPresented: $showAlert) {
            Alert(title: Text(alertTitle), message: Text(alertMessage))
        }
    }
    
    private func requestCalendarPermission(_ event: Event) {
        let eventStore = EKEventStore()
        
        eventStore.requestWriteOnlyAccessToEvents { granted, error in
            if granted && error == nil {
                let calendarEvent = EKEvent(eventStore: eventStore)
                calendarEvent.title = event.title
                calendarEvent.notes = event.description
                calendarEvent.startDate = event.date
                calendarEvent.endDate = event.date.addingTimeInterval(300)
                calendarEvent.calendar = eventStore.defaultCalendarForNewEvents
                
                do {
                    try eventStore.save(calendarEvent, span: .thisEvent)
                    alertTitle = "Success"
                    alertMessage = "The event has been successfully added to your calendar."
                    showAlert = true
                } catch {
                    alertTitle = "Error"
                    alertMessage = "Access to the calendar was denied."
                    showAlert = true
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
