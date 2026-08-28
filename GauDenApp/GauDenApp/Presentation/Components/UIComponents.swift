import SwiftUI

struct AuthTextField: View {
    let title: String, placeholder: String, icon: String
    @Binding var text: String
    var keyboardType: UIKeyboardType = .default
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title).font(.caption.weight(.semibold)).foregroundStyle(.secondary)
            HStack(spacing: 10) {
                Image(systemName: icon).foregroundStyle(.blue).frame(width: 20)
                TextField(placeholder, text: $text)
                    .keyboardType(keyboardType)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(keyboardType == .emailAddress ? .never : .words)
            }
            .padding(12)
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 10))
        }
    }
}

struct AuthSecureField: View {
    let title: String, placeholder: String, icon: String
    @Binding var text: String
    @State private var isVisible = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title).font(.caption.weight(.semibold)).foregroundStyle(.secondary)
            HStack(spacing: 10) {
                Image(systemName: icon).foregroundStyle(.blue).frame(width: 20)
                if isVisible {
                    TextField(placeholder, text: $text).autocorrectionDisabled().textInputAutocapitalization(.never)
                } else {
                    SecureField(placeholder, text: $text)
                }
                Button { isVisible.toggle() } label: {
                    Image(systemName: isVisible ? "eye.slash" : "eye").foregroundStyle(.secondary)
                }
            }
            .padding(12)
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 10))
        }
    }
}

struct PasswordStrengthView: View {
    let password: String
    private var strength: Int {
        var score = 0
        if password.count >= 6  { score += 1 }
        if password.count >= 10 { score += 1 }
        if password.contains(where: { $0.isNumber }) { score += 1 }
        if password.contains(where: { "!@#$%^&*".contains($0) }) { score += 1 }
        return score
    }
    private var textAndColor: (String, Color) {
        switch strength {
        case 0...1: return ("Yếu", .red)
        case 2: return ("Trung bình", .orange)
        case 3: return ("Tốt", .yellow)
        default: return ("Mạnh", .green)
        }
    }
    
    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<4, id: \.self) { idx in
                RoundedRectangle(cornerRadius: 2)
                    .frame(maxWidth: .infinity).frame(height: 4)
                    .foregroundColor(idx < strength ? textAndColor.1 : Color.gray.opacity(0.3))
            }
            Text(textAndColor.0).font(.caption2).foregroundColor(textAndColor.1).frame(width: 50)
        }
    }
}

struct ServerStatusBadge: View {
    let connected: Bool, checking: Bool
    var body: some View {
        HStack(spacing: 6) {
            if checking {
                ProgressView().scaleEffect(0.7)
                Text("Kiểm tra kết nối...")
            } else {
                Circle().fill(connected ? Color.green : Color.red).frame(width: 8, height: 8)
                Text(connected ? "Hệ thống Online" : "Mất kết nối Server")
            }
        }
        .font(.caption).foregroundStyle(.secondary).padding(.vertical, 6).padding(.horizontal, 12)
        .background(Color(.secondarySystemGroupedBackground)).clipShape(Capsule())
    }
}

struct SuccessBanner: View {
    let message: String
    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "checkmark.circle.fill").foregroundColor(.green)
            Text(message).font(.subheadline.weight(.medium)).foregroundColor(.green)
        }
        .frame(maxWidth: .infinity, alignment: .leading).padding(14)
        .background(Color.green.opacity(0.1)).clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
