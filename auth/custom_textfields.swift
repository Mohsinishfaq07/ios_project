//
//  custom_textfields.swift
//  auth
//
//  Created by mac on 06/11/2025.
//

import SwiftUI

// MARK: - CustomTextField Component
struct CustomTextField: View {
    let label: String
    let placeholder: String
    @Binding var text: String
    var isSecure: Bool = false
    var keyboardType: UIKeyboardType = .default

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(label)
                .font(.headline)
                .foregroundColor(.gray)

            Group {
                if isSecure {
                    SecureField(placeholder, text: $text)
                } else {
                    TextField(placeholder, text: $text)
                        .keyboardType(keyboardType)
                        .textInputAutocapitalization(.never)
                        
                }
            }
            .padding(.vertical, 20)
            .padding(.horizontal, 20)
            .frame(height: 60)
            .background(Color(.systemGray6))
            .cornerRadius(30)
        }
    }
}

// MARK: - Password Field Component
struct PasswordField: View {
    let label: String
    let placeholder: String
    @Binding var password: String
    @State private var isVisible = false

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(label)
                .font(.headline)
                .foregroundColor(.gray)

            HStack {
                Group {
                    if isVisible {
                        TextField(placeholder, text: $password)
                    } else {
                        SecureField(placeholder, text: $password)
                    }
                }
                .textInputAutocapitalization(.never)
                .multilineTextAlignment(.leading)

                Button(action: { isVisible.toggle() }) {
                    Image(systemName: isVisible ? "eye.slash.fill" : "eye.fill")
                        .foregroundColor(.gray)
                }
            }
            .padding()
            .frame(height: 55)
            .background(Color(.systemGray6))
            .cornerRadius(30)
        }
    }
}
