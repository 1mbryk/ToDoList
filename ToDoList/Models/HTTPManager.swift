import Foundation

class HTTPManager {
    let url = URL(string: "https://dummyjson.com/todos")!
    private let session: URLSession
    
    init(session: URLSession = URLSession.shared) {
        self.session = session
    }
    
    func sendRequset(method: String = "GET", body: Data? = nil) async -> Data? {
        var request = URLRequest(url: url)
        request.httpMethod = method
        request.httpBody = body
        
        let answer = try? await session.data(for: request)
        
        return answer?.0
    }
}
