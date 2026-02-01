//
//  APIManager.swift
//  JERA
//
//  Created by VeBuIn on 27/01/21.
//

import Alamofire


/**
This class is used to perform all API executions for whole application.
 */
final class APIService {
    
    static let shared = APIService()
    private init() {}
    
    func fetchPosts() async throws -> [PostModel] {
        let url = URL(string: "https://jsonplaceholder.typicode.com/posts")!
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        
        return try JSONDecoder().decode([PostModel].self, from: data)
    }
    
    func createPost(request: CreatePostRequest) async throws -> CreatePostResponse {
            
            let url = URL(string: "https://jsonplaceholder.typicode.com/posts")!
            var urlRequest = URLRequest(url: url)
            
            urlRequest.httpMethod = "POST"
            urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
            
            urlRequest.httpBody = try JSONEncoder().encode(request)
            
            let (data, response) = try await URLSession.shared.data(for: urlRequest)
            
            guard let httpResponse = response as? HTTPURLResponse,
                  (200...299).contains(httpResponse.statusCode) else {
                throw URLError(.badServerResponse)
            }
            
            return try JSONDecoder().decode(CreatePostResponse.self, from: data)
        }
    
}
