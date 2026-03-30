//
//  RestaurantManager.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 10.03.2026.
//

import Foundation

protocol RestaurantManagerProtocol {
    func getListOfLocations() async throws -> [RestaurantLocation]
    func getTableAvailability(locationId: String, date: String, time: String, guests: String) async throws -> TablesResponse
    func getListOfPopularDishes() async throws -> [Dish]
    func getListOfLocationsWithInfo() async throws -> [Location]
    func getListOfSpecialDishes(locationId: String) async throws -> [Dish]
    func getFeedbacks(locationId: String, sort: String, type: String) async throws -> [Feedback]
}

final class MOCK_RestaurantManager: RestaurantManagerProtocol {
    func getListOfLocations() -> [RestaurantLocation] {
        guard let url = Bundle.main.url(forResource: "restaurants_mock", withExtension: "json") else {
            fatalError("JSON file not found")
        }
        
        do {
            let data = try Data(contentsOf: url)
            let response = try JSONDecoder().decode(Locations.self, from: data)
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
                                                                            errors: "Guests value is not a valid number") }
            
            let filteredTables = response.data.filter {
                $0.locationId == locationId &&
                $0.capacity >= guestsCount &&
                $0.availableSlots.contains(time)
            }
            
            return TablesResponse(message: response.message, data: filteredTables, errors: nil)
        } catch {
            print("DEBUG: Decoding error:", error)
            return TablesResponse(message: "Failed to load tables", data: [], errors: error.localizedDescription)
        }
    }
    
    //TODO: - FIX
    func getListOfPopularDishes() async throws -> [Dish] {
        return []
    }
    
    func getListOfLocationsWithInfo() async throws -> [Location] {
        return []
    }
    
    func getListOfSpecialDishes() async throws -> [Dish] {
        return []
    }
    
    func getListOfSpecialDishes(locationId: String) async throws -> [Dish] {
        return []
    }
    
    func getFeedbacks(locationId: String, sort: String, type: String) async throws -> [Feedback] {
        return []
    }
}

final class LIVE_RestaurantManager: RestaurantManagerProtocol {
    private let baseURL = "https://6lrgphah4e.execute-api.eu-west-2.amazonaws.com/dev2"
    
    func getListOfLocations() async throws -> [RestaurantLocation] {
        guard let url = URL(string: "\(baseURL)/locations/select-options") else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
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
            let decodedResponse = try JSONDecoder().decode(Locations.self, from: data)
            return decodedResponse.data
        } catch {
            print("DEBUG: Decoding error: \(error)")
            throw error
        }
    }
    
    func getTableAvailability(locationId: String, date: String, time: String, guests: String) async throws -> TablesResponse {
        guard var components = URLComponents(string: "\(baseURL)/bookings/tables") else {
            throw URLError(.badURL)
        }
        
        components.queryItems = [
            URLQueryItem(name: "locationId", value: locationId),
            URLQueryItem(name: "date", value: date),
            URLQueryItem(name: "time", value: time),
            URLQueryItem(name: "guests", value: guests)
        ]
        
        guard let url = components.url else { throw URLError(.badURL) }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("customer-1", forHTTPHeaderField: "X-Mock-User-Id")
        request.setValue("CUSTOMER", forHTTPHeaderField: "X-Mock-Role")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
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
    
    //TODO: - FIX
    func getListOfPopularDishes() async throws -> [Dish] {
        guard let url = URL(string: "https://sjlxvv23gh.execute-api.eu-west-2.amazonaws.com/api/dishes/popular") else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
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
            
            if let error = decodedResponse.error {
                throw NSError(domain: error, code: 0)
            }
            
            return decodedResponse.data
            
        } catch {
            print("DEBUG: Decoding error: \(error)")
            throw error
        }
    }
    
    func getListOfLocationsWithInfo() async throws -> [Location] {
        guard let url = URL(string: "https://sjlxvv23gh.execute-api.eu-west-2.amazonaws.com/api/locations") else { throw URLError(.badURL) }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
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
            
            if let error = decodedResponse.error {
                throw NSError(domain: error, code: 0)
            }
            
            return decodedResponse.data
            
        } catch {
            print("DEBUG: Decoding error: \(error)")
            throw error
        }
    }
    
    func getListOfSpecialDishes(locationId: String) async throws -> [Dish] {
        guard let url = URL(string: "https://sjlxvv23gh.execute-api.eu-west-2.amazonaws.com/api/locations/\(locationId)/speciality-dishes") else { throw URLError(.badURL) }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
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
            
            if let error = decodedResponse.error {
                throw NSError(domain: error, code: 0)
            }
            
            return decodedResponse.data
            
        } catch {
            print("DEBUG: Decoding error: \(error)")
            throw error
        }
    }
    
    func getFeedbacks(locationId: String, sort: String, type: String) async throws -> [Feedback] {
        guard var components = URLComponents(string: "https://sjlxvv23gh.execute-api.eu-west-2.amazonaws.com/api/locations/\(locationId)/feedbacks") else {
            throw URLError(.badURL)
        }

        components.queryItems = [
            URLQueryItem(name: "type", value: String(describing: type)),
            URLQueryItem(name: "sort", value: String(describing: sort))
        ]

        guard let url = components.url else {
            throw URLError(.badURL)
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        let (data, response) = try await URLSession.shared.data(for: request)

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
            
            if let error = decodedResponse.errors {
                throw NSError(domain: error, code: 0)
            }
            
            return decodedResponse.data.content
            
        } catch {
            print("DEBUG: Decoding error: \(error)")
            throw error
        }
    }
}

