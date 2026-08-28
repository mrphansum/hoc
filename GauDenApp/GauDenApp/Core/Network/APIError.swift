import Foundation

enum APIError: LocalizedError {
    case invalidURL
    case invalidResponse
    case httpError(Int)
    case decodingError
    case unauthorized
    case serverMessage(String)
    
    var errorDescription: String? {
        switch self {
        case .invalidURL: return "Đường dẫn kết nối API không đúng cấu hình."
        case .invalidResponse: return "Phản hồi từ Gateway không hợp lệ."
        case .httpError(let code): return "Hệ thống gặp sự cố phản hồi (Mã lỗi: \(code))."
        case .decodingError: return "Lỗi đồng bộ cấu trúc gói tin."
        case .unauthorized: return "Phiên làm việc hết hạn, vui lòng đăng nhập lại."
        case .serverMessage(let msg): return msg
        }
    }
}
