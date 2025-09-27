import Foundation

struct CryptoModel: Codable {
    let data: [CryptoDetail]
}

struct CryptoDetail: Codable {
    let id: String
    let rank: String
    let symbol: String
    let changePercent24Hr: String
}



struct ArticleResponse: Codable {
    let records: [ArticleRecord]
}

struct ArticleRecord: Codable {
    let fields: ArticleFields?
}

struct ArticleFields: Codable {
    let name: String?
    let text: String?
    let authorName: String?
    let authorImage: [ImageInfo]?
    let postImage: [ImageInfo]?
    let id: String?
}

struct ImageInfo: Codable {
    let id: String
    let width: Int
    let height: Int
    let url: String
}
