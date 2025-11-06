//
//  login_screen.swift
//  auth
//
//  Created by mac on 06/11/2025.
//

import SwiftUI





// MARK: - Login Screen
struct LoginScreen: View {
    // MARK: - State Variables
     @State private var email = ""
     @State private var password = ""
    @State private var message = ""
    @State private var navigateToSignup = false

    var body: some View {
        NavigationStack{
            VStack(spacing: 20) {
                // MARK: - Header
                Text("Welcome Back!")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.bottom, 5)

                // MARK: - Input Fields
                Group {
               
                    CustomTextField(
                        label: "Email",
                        placeholder: "Enter your email",
                        text: $email,
                        keyboardType: .emailAddress
                    )
                   
                    PasswordField(
                        label: "Password",
                        placeholder: "Enter your password",
                        password: $password
                    )
                }
                .padding(.horizontal, 16)

                Spacer().frame(height: 10)

                // MARK: - Login Button
                Button(action: validateForm) {
                    Text("Login")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(30)
                        .padding(.horizontal, 20)
                }
                NavigationLink(destination: SignupScreen(), isActive: $navigateToSignup) {
                    EmptyView()
                }

                // MARK: - Message
                if !message.isEmpty {
                    Text(message)
                        .foregroundColor(message.contains("successful") ? .green : .red)
                        .padding(.top, 5)
                }

                Spacer()
            }
        } .navigationBarBackButtonHidden(true)
    }

    // MARK: - Validation Logic
    private func validateForm() {
        if  email.isEmpty ||  password.isEmpty {
            message = "Please fill all fields"
        } else if password.count < 6 {
            message = "Password must be at least 6 characters"
        } else {
            navigateToSignup = true
            message = "Login successful 🎉"
        }
    }
}

// MARK: - Preview
#Preview {
    LoginScreen()
}
