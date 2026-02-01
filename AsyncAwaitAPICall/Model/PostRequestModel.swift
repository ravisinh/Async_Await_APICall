//
//  PostRequestModel.swift
//  AsyncAwaitAPICall

struct CreatePostRequest: Codable {
    let title: String
    let body: String
    let userId: Int
}

struct CreatePostResponse: Codable {
    let id: Int
    let title: String
    let body: String
    let userId: Int
}
