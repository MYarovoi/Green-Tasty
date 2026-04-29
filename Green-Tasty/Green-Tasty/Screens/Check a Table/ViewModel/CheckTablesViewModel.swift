//
//  CheckTablesViewModel.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import Foundation

@MainActor
@Observable
final class CheckTablesViewModel {
    private let restaurantManager: RestaurantManagerProtocol
    let coordinator: AppCoordinator
    private(set) var restaurants: [Location] = []
    private(set) var availableTables: [TableAvailability] = []

    var isExpandedAddressMenu: Bool = false
    var isExpandedDateMenu: Bool = false
    var isExpandedTimeMenu: Bool = false
    var isExpandedMoreButton: Bool = false

    var slotPairs: [TimeSlot] {
        let slots = availableTables
            .flatMap { $0.availableSlots }
            .sorted()

        let selectedTimeString = timeString

        return slots
            .filter { $0 >= selectedTimeString }
            .map { start in
                let startDate = start.toDate()!
                let endDate = startDate.addingTimeInterval(90 * 60)

                return TimeSlot(startTime: start, endTime: endDate.toString)
            }
    }

    var availableTimeRange: ClosedRange<Date> {
        let calendar = Calendar.current

        let startOfDay = calendar.startOfDay(for: selectedDate)

        let openTime = calendar.date(bySettingHour: 10, minute: 0, second: 0, of: startOfDay)!
        let closeTime = calendar.date(bySettingHour: 23, minute: 0, second: 0, of: startOfDay)!

        if calendar.isDateInToday(selectedDate) {
            return max(Date(), openTime)...closeTime
        } else {
            return openTime...closeTime
        }
    }

    var selectedRestaurant: Location?
    var pendingRestaurant: Location?

    var selectedDate: Date = Date()
    var dateString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        formatter.timeZone = TimeZone.current
        return formatter.string(from: selectedDate)
    }
    var hasSelectedDate = false

    private let slotInputFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter
    }()

    private let slotOutputFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "h:mm a"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        return formatter
    }()

    var selectedTime: Date = Date()
    var timeString: String { slotInputFormatter.string(from: selectedTime) }

    var hasSelectedTime = false
    
    var selectedTimeTo: Date = Date()
    var timeToString: String { slotInputFormatter.string(from: selectedTimeTo) }
    
    var maximumTimeTo: Date {
        selectedTime.addingTimeInterval(4 * 60 * 60) // 4 часа в секундах
    }
    
    var availableTimeToRange: ClosedRange<Date> {
        let minTimeTo = selectedTime.addingTimeInterval(30 * 60) // минимум 30 минут от старта
        let maxTimeTo = selectedTime.addingTimeInterval(4 * 60 * 60) // максимум 4 часа от старта
        return minTimeTo...maxTimeTo
    }

    var guestCount: Int = 1

    init(restaurantManager: RestaurantManagerProtocol, coordinator: AppCoordinator) {
        self.restaurantManager = restaurantManager
        self.coordinator = coordinator
    }

    func fetchRestaurants() async {
        do {
            restaurants = try await restaurantManager.getListOfLocations()
        } catch {
            print("DEBUG: Failed to load restaurants: \(error)")
        }
    }

    func fetchAvailableTables() async {
        guard let locationId = selectedRestaurant?.id else { return }

        do {
            let request = try await restaurantManager.getTableAvailability(locationId: locationId, date: dateString, time: timeString, guests: guestsString)

            availableTables = request.data
        } catch {
            availableTables = []

            print("DEBUG: Failed to load table availability: \(error)")
        }
    }

    func formatSlot(_ slot: String) -> String {
        guard let date = slotInputFormatter.date(from: slot) else { return slot }
        return slotOutputFormatter.string(from: date)
    }

    func makeReservationParameters(for table: TableAvailability, timeFrom: String, timeTo: String) -> ReservationParameters {
        ReservationParameters(
            table: table,
            date: dateString,
            guestsNumber: guestCount,
            timeFrom: timeFrom,
            timeTo: timeTo
        )
    }
    
    func validateTimeTo(_ timeTo: Date) -> Bool {
        let minTimeTo = selectedTime.addingTimeInterval(30 * 60)
        let maxTimeTo = selectedTime.addingTimeInterval(4 * 60 * 60)
        return timeTo >= minTimeTo && timeTo <= maxTimeTo
    }
    
    func updateSelectedTime(_ newTime: Date) {
        selectedTime = newTime
        
        let minTimeTo = newTime.addingTimeInterval(30 * 60)
        let maxTimeTo = newTime.addingTimeInterval(4 * 60 * 60)
        
        if selectedTimeTo < minTimeTo {
            selectedTimeTo = newTime.addingTimeInterval(90 * 60)
        } else if selectedTimeTo > maxTimeTo {
            selectedTimeTo = maxTimeTo
        }
    }

    func confirmSelection() {
        selectedRestaurant = pendingRestaurant
    }

    func getTimeSlots(for table: TableAvailability) -> [TimeSlot] {
        let slots = table.availableSlots.sorted()
        let selectedTimeString = timeString

        return slots
            .filter { $0 >= selectedTimeString }
            .map { start in
                let startDate = start.toDate()!
                let endDate = startDate.addingTimeInterval(90 * 60)

                return TimeSlot(startTime: start, endTime: endDate.toString)
            }
    }
}

extension CheckTablesViewModel: GuestsPickerProtocol {
    var guestsString: String {
        get { String(guestCount) }
        set {
            if let value = Int(newValue) {
                guestCount = max(1, value)
            }
        }
    }

    func incrementGuestCount() {
        self.guestCount += 1
    }

    func decrementGuestCount() {
        guard self.guestCount > 1 else { return }
        self.guestCount -= 1
    }
}
