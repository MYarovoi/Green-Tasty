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
}

