//
//  RestaurantManager.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import Foundation

@MainActor
protocol RestaurantManagerProtocol {
    func getListOfLocations() async throws -> [Location]
    func getTableAvailability(locationId: String, date: String, time: String, guests: String) async throws -> TablesResponse
    func getListOfPopularDishes() async throws -> [Dish]
    func getListOfLocationsWithInfo() async throws -> [Location]
    func getLocationDetails(locationId: String) async throws -> Location
    func getListOfSpecialDishes(locationId: String) async throws -> [Dish]
    func getFeedbacks(locationId: String) async throws -> [Feedback]
    func getMenu(category: String?) async throws -> [Dish]
    func getDishInfo(locationId: String, dishID: String) async throws -> DishInfo
}

final class MockRestaurantManager: RestaurantManagerProtocol {
    func getListOfLocations() -> [Location] {
        guard let url = Bundle.main.url(forResource: "restaurants_mock", withExtension: "json") else {
            fatalError("JSON file not found")
        }

        do {
            let data = try Data(contentsOf: url)
            let response = try JSONDecoder().decode(LocationsWithInfo.self, from: data)
            return response.data
        } catch {
            print("DEBUG: Decoding error:", error)
            return []
        }
    }

    func getTableAvailability(locationId: String, date: String, time: String, guests: String) -> TablesResponse {
        guard let url = Bundle.main.url(forResource: "tables_mock", withExtension: "json") else {
            fatalError("JSON file not found")
        }

        do {
            let data = try Data(contentsOf: url)
            let response = try JSONDecoder().decode(TablesResponse.self, from: data)

            guard let guestsCount = Int(guests) else { return TablesResponse(message: "Invalid guests count",
                                                                             data: [],
                                                                             errors: ["guests": "Guests value is not a valid number"]) }

            let filteredTables = response.data.filter {
                $0.locationId == locationId &&
                $0.capacity >= guestsCount &&
                $0.availableSlots.contains(time)
            }

            return TablesResponse(message: response.message, data: filteredTables, errors: nil)
        } catch {
            print("DEBUG: Decoding error:", error)
            return TablesResponse(message: "Failed to load tables", data: [], errors: ["message": error.localizedDescription])
        }
    }

    func getListOfPopularDishes() async throws -> [Dish] {
        guard let url = Bundle.main.url(forResource: "popular_dishes_mock", withExtension: "json") else {
            fatalError("JSON file not found")
        }

        do {
            let data = try Data(contentsOf: url)
            let response = try JSONDecoder().decode(DishList.self, from: data)
            return response.data
        } catch {
            print("DEBUG: Decoding error:", error)
            return []
        }
    }

    func getListOfLocationsWithInfo() async throws -> [Location] {
        guard let url = Bundle.main.url(forResource: "locations_with_info_mock", withExtension: "json") else {
            fatalError("JSON file not found")
        }

        do {
            let data = try Data(contentsOf: url)
            let response = try JSONDecoder().decode(LocationsWithInfo.self, from: data)
            return response.data
        } catch {
            print("DEBUG: Decoding error:", error)
            return []
        }
    }
    
    func getLocationDetails(locationId: String) async throws -> Location {
        guard let location = try await getListOfLocationsWithInfo().first(where: { $0.id == locationId }) else {
            throw URLError(.badServerResponse)
        }

        return location
    }

    func getListOfSpecialDishes(locationId: String) async throws -> [Dish] {
        guard let url = Bundle.main.url(forResource: "special_dishes_mock", withExtension: "json") else {
            fatalError("JSON file not found")
        }

        do {
            let data = try Data(contentsOf: url)

            if let response = try? JSONDecoder().decode(DishList.self, from: data) {
                return response.data
            }

            print("DEBUG: Unable to decode special dishes")
            return []
        } catch {
            print("DEBUG: Decoding error:", error)
            return []
        }
    }

    func getFeedbacks(locationId: String) async throws -> [Feedback] {
        guard let url = Bundle.main.url(forResource: "feedbacks_mock", withExtension: "json") else {
            fatalError("JSON file not found")
        }

        do {
            let data = try Data(contentsOf: url)
            let response = try JSONDecoder().decode(FeedbacksResponse.self, from: data)

            let filteredFeedbacks = response.data.filter { $0.locationId == locationId }
            return filteredFeedbacks
        } catch {
            print("DEBUG: Decoding error:", error)
            return []
        }
    }

    func getMenu(category: String?) async throws -> [Dish] {
        guard let url = Bundle.main.url(forResource: "MenuFile", withExtension: "json") else {
            fatalError("JSON file not found")
        }

        do {
            let data = try Data(contentsOf: url)

            if let response = try? JSONDecoder().decode(DishList.self, from: data) {
                guard let category else {
                    return response.data
                }
                return response.data.filter { $0.category == category }
            }

            print("DEBUG: Unable to decode dishes")
            return []
        } catch {
            print("DEBUG: Decoding error:", error)
            return []
        }
    }
    
    func getDishInfo(locationId: String, dishID: String) async throws -> DishInfo {
        guard let url = Bundle.main.url(forResource: "DishInfoScreen", withExtension: "json") else {
            fatalError("JSON file not found")
        }
        
        do {
            let data = try Data(contentsOf: url)
            let response = try JSONDecoder().decode(DishInfoResponse.self, from: data)
            
            return response.data
        } catch {
            print("DEBUG: Decoding error:", error)
            throw error
        }
    }
}

final class LiveRestaurantManager: RestaurantManagerProtocol {
    private let sessionManager: SessionManager?
    
    init(sessionManager: SessionManager? = nil) {
        self.sessionManager = sessionManager
    }
    
    func getListOfLocations() async throws -> [Location] {
        guard let url = URL(string: "https://restaurant-api-handler-run21-team2-dev-dev.development.krci-dev.cloudmentor.academy/api/locations") else {
            throw URLError(.badURL)
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        let (data, response) = try await authorizedData(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        print("DEBUG: Response status code: \(httpResponse.statusCode)")

        guard (200...299).contains(httpResponse.statusCode) else {
            if let errorString = String(data: data, encoding: .utf8) {
                print("DEBUG: Error response: \(errorString)")
            }
            throw URLError(.badServerResponse)
        }

        do {
            let decodedResponse = try JSONDecoder().decode(LocationsWithInfo.self, from: data)
            return decodedResponse.data
        } catch {
            print("DEBUG: Decoding error: \(error)")
            throw error
        }
    }

    func getTableAvailability(locationId: String, date: String, time: String, guests: String) async throws -> TablesResponse {
        guard var components = URLComponents(string: "https://restaurant-api-handler-run21-team2-dev-dev.development.krci-dev.cloudmentor.academy/api/bookings/tables") else {
            throw URLError(.badURL)
        }

        components.queryItems = [
            URLQueryItem(name: "locationId", value: locationId),
            URLQueryItem(name: "guests", value: guests),
            URLQueryItem(name: "date", value: date),
            URLQueryItem(name: "time", value: time)
        ]

        guard let url = components.url else { throw URLError(.badURL) }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        let (data, response) = try await authorizedData(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        print("DEBUG: Response status code: \(httpResponse.statusCode)")

        guard (200...299).contains(httpResponse.statusCode) else {
            if let errorString = String(data: data, encoding: .utf8) {
                print("DEBUG: Error response: \(errorString)")
            }
            throw URLError(.badServerResponse)
        }

        do {
            return try JSONDecoder().decode(TablesResponse.self, from: data)
        } catch {
            print("DEBUG: Decoding error: \(error)")
            throw error
        }
    }

    func getListOfPopularDishes() async throws -> [Dish] {
        guard let url = URL(string: "https://restaurant-api-handler-run21-team2-dev-dev.development.krci-dev.cloudmentor.academy/api/dishes/popular") else { throw URLError(.badURL) }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        let (data, response) = try await authorizedData(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        print("DEBUG: Response status code: \(httpResponse.statusCode)")

        guard (200...299).contains(httpResponse.statusCode) else {
            if let errorString = String(data: data, encoding: .utf8) {
                print("DEBUG: Error response: \(errorString)")
            }
            throw URLError(.badServerResponse)
        }

        do {
            let decodedResponse = try JSONDecoder().decode(DishList.self, from: data)

            if let errors = decodedResponse.errors, !errors.isEmpty {
                throw NSError(domain: errors.values.joined(separator: "\n"), code: 0)
            }

            return decodedResponse.data

        } catch {
            print("DEBUG: Decoding error: \(error)")
            throw error
        }
    }

    func getListOfLocationsWithInfo() async throws -> [Location] {
        guard let url = URL(string: "https://restaurant-api-handler-run21-team2-dev-dev.development.krci-dev.cloudmentor.academy/api/locations") else { throw URLError(.badURL) }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        let (data, response) = try await authorizedData(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        print("DEBUG: Response status code: \(httpResponse.statusCode)")

        guard (200...299).contains(httpResponse.statusCode) else {
            if let errorString = String(data: data, encoding: .utf8) {
                print("DEBUG: Error response: \(errorString)")
            }
            throw URLError(.badServerResponse)
        }

        do {
            let decodedResponse = try JSONDecoder().decode(LocationsWithInfo.self, from: data)

            if let errors = decodedResponse.errors, !errors.isEmpty {
                throw NSError(domain: errors.values.joined(separator: "\n"), code: 0)
            }

            return decodedResponse.data

        } catch {
            print("DEBUG: Decoding error: \(error)")
            throw error
        }
    }
    
    func getLocationDetails(locationId: String) async throws -> Location {
        guard let url = URL(string: "https://restaurant-api-handler-run21-team2-dev-dev.development.krci-dev.cloudmentor.academy/api/locations/\(locationId)") else {
            throw URLError(.badURL)
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        let (data, response) = try await authorizedData(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            if let errorString = String(data: data, encoding: .utf8) {
                print("DEBUG: Location details error response: \(errorString)")
            }
            throw URLError(.badServerResponse)
        }

        do {
            let decodedResponse = try JSONDecoder().decode(LocationDetailsResponse.self, from: data)

            if let errors = decodedResponse.errors, !errors.isEmpty {
                throw NSError(domain: errors.values.joined(separator: "\n"), code: 0)
            }

            return decodedResponse.data
        } catch {
            print("DEBUG: Location details decoding error: \(error)")
            throw error
        }
    }

    func getListOfSpecialDishes(locationId: String) async throws -> [Dish] {
        guard let url = URL(string: "https://restaurant-api-handler-run21-team2-dev-dev.development.krci-dev.cloudmentor.academy/api/locations/\(locationId)/speciality-dishes") else { throw URLError(.badURL) }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        let (data, response) = try await authorizedData(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        print("DEBUG: Response status code: \(httpResponse.statusCode)")

        guard (200...299).contains(httpResponse.statusCode) else {
            if let errorString = String(data: data, encoding: .utf8) {
                print("DEBUG: Error response: \(errorString)")
            }
            throw URLError(.badServerResponse)
        }

        do {
            let decodedResponse = try JSONDecoder().decode(DishList.self, from: data)

            if let errors = decodedResponse.errors, !errors.isEmpty {
                throw NSError(domain: errors.values.joined(separator: "\n"), code: 0)
            }

            return decodedResponse.data

        } catch {
            print("DEBUG: Decoding error: \(error)")
            throw error
        }
    }

    func getFeedbacks(locationId: String) async throws -> [Feedback] {
        guard let url = URL(string: "https://restaurant-api-handler-run21-team2-dev-dev.development.krci-dev.cloudmentor.academy/api/locations/\(locationId)/feedbacks") else { throw URLError(.badURL) }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        let (data, response) = try await authorizedData(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        print("DEBUG: Response status code: \(httpResponse.statusCode)")

        guard (200...299).contains(httpResponse.statusCode) else {
            if let errorString = String(data: data, encoding: .utf8) {
                print("DEBUG: Error response: \(errorString)")
            }
            throw URLError(.badServerResponse)
        }

        do {
            let decodedResponse = try JSONDecoder().decode(FeedbacksResponse.self, from: data)

            if let errors = decodedResponse.errors, !errors.isEmpty {
                throw NSError(domain: errors.values.joined(separator: "\n"), code: 0)
            }

            return decodedResponse.data

        } catch {
            print("DEBUG: Decoding error: \(error)")
            throw error
        }
    }

    func getMenu(category: String?) async throws -> [Dish] {
        guard var components = URLComponents(
            string: "https://restaurant-api-handler-run21-team2-dev-dev.development.krci-dev.cloudmentor.academy/api/menu"
        ) else {
            throw URLError(.badURL)
        }
        
        if let category {
            components.queryItems = [
                URLQueryItem(name: "category", value: category)
            ]
        }
        
        guard let url = components.url else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        
        let (data, response) = try await authorizedData(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        print("DEBUG: Response status code: \(httpResponse.statusCode)")

        guard (200...299).contains(httpResponse.statusCode) else {
            if let errorString = String(data: data, encoding: .utf8) {
                print("DEBUG: Error response: \(errorString)")
            }
            throw URLError(.badServerResponse)
        }

        do {
            let decodedResponse = try JSONDecoder().decode(DishList.self, from: data)

            if let errors = decodedResponse.errors, !errors.isEmpty {
                throw NSError(domain: errors.values.joined(separator: "\n"), code: 0)
            }

            return decodedResponse.data

        } catch {
            print("DEBUG: Decoding error: \(error)")
            throw error
        }
    }
    
    func getDishInfo(locationId: String, dishID: String) async throws -> DishInfo {
        guard let url = URL(string: "https://restaurant-api-handler-run21-team2-dev-dev.development.krci-dev.cloudmentor.academy/api/locations/\(locationId)/dishes/\(dishID)") else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        
        let (data, response) = try await authorizedData(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        
        print("DEBUG: Response status code: \(httpResponse.statusCode)")
        
        guard (200...299).contains(httpResponse.statusCode) else {
            if let errorString = String(data: data, encoding: .utf8) {
                print("DEBUG: Error response: \(errorString)")
            }
            throw URLError(.badServerResponse)
        }
        
        do {
            let decodedResponse = try JSONDecoder().decode(DishInfoResponse.self, from: data)
            
            return decodedResponse.data
        } catch {
            print("DEBUG: Decoding error: \(error)")
            throw error
        }
    }
    
    private func authorizedData(for request: URLRequest) async throws -> (Data, URLResponse) {
        guard let sessionManager,
              let accessToken = sessionManager.token?.accessToken else {
            throw URLError(.userAuthenticationRequired)
        }

        var authorizedRequest = request
        authorizedRequest.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")

        let firstAttempt = try await URLSession.shared.data(for: authorizedRequest)

        if let httpResponse = firstAttempt.1 as? HTTPURLResponse,
           httpResponse.statusCode == 401 {
            try await sessionManager.refreshToken()

            guard let newAccessToken = sessionManager.token?.accessToken else {
                throw URLError(.userAuthenticationRequired)
            }

            authorizedRequest.setValue("Bearer \(newAccessToken)", forHTTPHeaderField: "Authorization")
            return try await URLSession.shared.data(for: authorizedRequest)
        }

        return firstAttempt
    }
}
