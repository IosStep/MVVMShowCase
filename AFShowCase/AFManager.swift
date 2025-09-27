import Foundation
import Alamofire


class AlamofireManager {
    static let shared = AlamofireManager()
    let header: HTTPHeaders = [HTTPHeader(name: "Authorization", value: "Bearer patFwRWBb7nuMULG9.448e1a53a20c99b507bd19cf4e90924b1a0d168431ccd6d96a72a50e17a38c77"),
                HTTPHeader(name: "Accept", value: "application/json"),
                HTTPHeader(name: "Content-Type", value: "application/json"),
    ]
    
    
    func getRequest<T: Codable>(url: String, parametrs: Parameters?, complition:
                                @escaping(Result<T, AFError>) -> ()){
        AF.request(url, method: . get, parameters: parametrs, headers: header)
            .responseDecodable(of: T.self) { response in
                complition(response.result)
            }
    }
    
    func postRequest<T:Codable, J: Codable>(url: String, parameters: Parameters?, body: J, completion: @escaping (Result<T, AFError>) -> ()) {
        
        let jsonEncoder = JSONEncoder()
        do {
            let data = try jsonEncoder.encode(body)
            AF.upload(data, to: url, method: .post, headers: header)
                .validate(statusCode: 200..<300)
                .responseDecodable(decoder: JSONDecoder()) { response in
                    completion(response.result)
                }
        } catch {
            print(error)
        }
        
    }
}
