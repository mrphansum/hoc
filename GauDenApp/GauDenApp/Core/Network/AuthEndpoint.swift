
import Foundation

enum AuthEndpoint: Endpoint {
    case ping
    case login(LoginRequest)
    case register(RegisterRequest)
    case refresh(String)
    
    var path: String {
        switch self {
        case .ping: return "/ping"
        case .login: return "/api/auth/login"
        case .register: return "/api/auth/register"
        case .refresh: return "/api/auth/refresh"
        }
    }
    
    var method: HTTPMethod {
        switch self {
        case .ping: return .get
        case .login, .register, .refresh: return .post
        }
    }
    
    var headers: [String: String]? {
        ["Content-Type": "application/json"]
    }
    
    var body: Data? {
        switch self {
        case .ping: return nil
        case .login(let req): return try? JSONEncoder().encode(req)
        case .register(let req): return try? JSONEncoder().encode(req)
        case .refresh(let token): return try? JSONEncoder().encode(["refreshToken": token])
        }
    }
}
