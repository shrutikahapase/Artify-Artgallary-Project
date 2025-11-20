//
//  DatabaseManager.swift
//  ArtGallary
//
//  Created by User on 26/08/25.
//

import Foundation

//struct Welcome: Codable {
//    let count: Int
//    let result: [Result]
//}
//struct Result: Codable {
//    let id, title: String
//    let imageURL: String
//    let date, createdAt, updateAt: String
//    let v: Int
//
//    enum CodingKeys: String, CodingKey {
//        case id = "_id"
//        case title, imageURL, date, createdAt, updateAt
//        case v = "__v"
//    }
//}

struct Welcome: Codable {
    let count: Int
    let result: [Result]
}

// MARK: - Result
struct Result: Codable {
    let id, title: String
    let imageURL: String
    let createdAt, updatedAt: String
    let v: Int

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case title
        case imageURL = "imageUrl"
        case createdAt, updatedAt
        case v = "__v"
    }
}
//Gallary Event
//struct GallaryEvent: Codable {
//    let id: String
//    let imageURL: String
//    let title, location, date, contact: String
//    let ticketPrice: Int
//    let about, createdAt, updatedAt: String
//    let v: Int
//    
//    enum CodingKeys: String, CodingKey {
//        case id = "_id"
//        case imageURL = "imageUrl"
//        case title, location, date, contact, ticketPrice, about, createdAt, updatedAt
//        case v = "__v"
//    }
//}
//struct GallaryEvent: Codable {
//    let id: String
//    let imageURL: String
//    let title, location, date, contact: String
//    let email: String
//    let ticketPrice: Int
//    let about, createdAt, updatedAt: String
//    let v: Int
//    let artist: String?
//    
//    enum CodingKeys: String, CodingKey {
//        case id = "_id"
//        case imageURL = "imageUrl"
//        case title, location, date, contact, email, ticketPrice, about, createdAt, updatedAt,artist
//        case v = "__v"
//        case artist
//    }
//}

//struct GallaryEvent: Codable {
//    let id: String
//    let imageURL: String
//    let title, location, date, contact: String
//    let email: String
//    let ticketPrice: Int
//    let about, artist, createdAt, updatedAt: String
//    let v: Int
//
//    enum CodingKeys: String, CodingKey {
//        case id = "_id"
//        case imageURL = "imageUrl"
//        case title, location, date, contact, email, ticketPrice, about, artist, createdAt, updatedAt
//        case v = "__v"
//    }
//}

struct GallaryEvent: Codable {
    let id: String
    let imageURL: String
    let title, location, date, contact: String
    let email: String
    let ticketPrice: Int
    let about, artist, createdAt, updatedAt: String
    let v: Int

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case imageURL = "imageUrl"
        case title, location, date, contact, email, ticketPrice, about, artist, createdAt, updatedAt
        case v = "__v"
    }
}
//+++++
struct TrendingEvent: Codable {
    let count: Int
    let artworks: [Artwork]
}

// MARK: - Artwork
struct Artwork: Codable {
    let id: String
    let imageURL: String
    let title: String
    let type: TypeEnum
    let size, medium, style, about: String
    let price: Int
    let rating: Double
    let gallery: Gallery
    let artist: Artist
    let createdAt, updatedAt: String
    let v: Int

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case imageURL = "imageUrl"
        case title, type, size, medium, style, about, price, rating, gallery, artist, createdAt, updatedAt
        case v = "__v"
    }
}

// MARK: - Artist
struct Artist: Codable {
    let id, name: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case name
    }
}

// MARK: - Gallery
struct Gallery: Codable {
    let id, title, location: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case title, location
    }
}

enum TypeEnum: String, Codable {
    case painting = "Painting"
    case photography = "Photography"
}




// MARK: - Response Models

struct AddUserResponse: Codable {
    let message: String
    let user: UserData?
    let error: String?
}

struct UserData: Codable {
    let id: String
    let name: String
    let email: String
    let contact: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case name, email, contact
    }
}

// MARK: - Request Model

struct NewUser: Codable {
    let name: String
    let email: String
    let contact: String
    let password: String
}

// get api  - cart item


//struct GetCartItem: Codable {
//    let user: String
//    let items: [CartItem]
//    let totalAmount: Int
//}
//
//struct CartItem: Codable {
//    let title: String
//    let artist: String
//    let image: String
//    let size: String
//    let medium: String
//    let price: Int
//    let rating: Double
//    let quantity: Int
//    
//}
struct GetCartItem: Codable {
    let user: String
    var items: [CartItem]
    let totalAmount: Int
}

// MARK: - Item
struct CartItem: Codable {
    let artwork, title, artist: String
    let image: String
    let size, medium: String
    let price: Int
    let rating: Double
    let quantity: Int
}
//struct Welcome: Codable {
//    let user: String
//    let items: [Item]
//    let totalAmount: Int
//}
//
//// MARK: - Item
//struct Item: Codable {
//    let artwork, title, artist: String
//    let image: String
//    let size, medium: String
//    let price: Int
//    let rating: Double
//    let quantity: Int
//}
