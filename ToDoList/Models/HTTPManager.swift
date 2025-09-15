import Foundation

class HTTPManager {
    let url = URL(string: "https://dummyjson.com/todos")!
    
    func sendRequset(method: String = "GET", body: Data? = nil) async -> Data? {
        var request = URLRequest(url: url)
        request.httpMethod = method
        request.httpBody = body
        
        let config = URLSessionConfiguration.default
        let session = URLSession(configuration: config)
        
        let answer = try? await session.data(for: request)
        
        return answer?.0
    }
}
