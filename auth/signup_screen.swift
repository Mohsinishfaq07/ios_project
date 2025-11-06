

// MARK: - Login Screen
import SwiftUI

struct SignupScreen: View {
    @State private var name = ""
    @State private var email = ""
    @State private var address = ""
    @State private var phoneNumber = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var message = ""
    @State private var navigateToLogin = false
    
    // 👇 Define focus states for each field
       @FocusState private var focusedField: Field?

       enum Field {
           case name, email, phone, address, password, confirmPassword
       }

    var body: some View {
        NavigationStack
        {
            VStack(spacing: 20) {
                
                // MARK: - Header (Fixed)
                Text("Welcome Back!")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.top, 40)
                
                // MARK: - Scrollable TextFields Section
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(spacing: 20) {
                        CustomTextField(
                            label: "Name",
                            placeholder: "Enter your name",
                            text: $name,
                            keyboardType: .namePhonePad
                        ) .focused($focusedField, equals: .name)
                            .submitLabel(.next)
                            .onSubmit { focusedField = .email }
                        
                        CustomTextField(
                            label: "Email",
                            placeholder: "Enter your email",
                            text: $email,
                            keyboardType: .emailAddress
                        ).focused($focusedField, equals: .email)
                            .submitLabel(.next)
                            .onSubmit { focusedField = .phone }
                        
                        CustomTextField(
                            label: "Phone number",
                            placeholder: "Enter your phone number",
                            text: $phoneNumber,
                            keyboardType: .phonePad
                        ).focused($focusedField, equals: .phone)
                            .submitLabel(.next)
                            .onSubmit { focusedField = .address }
                        
                        CustomTextField(
                            label: "Address",
                            placeholder: "Enter your address",
                            text: $address
                        ).focused($focusedField, equals: .address)
                            .submitLabel(.next)
                            .onSubmit { focusedField = .password }
                        
                        
                        PasswordField(
                            label: "Password",
                            placeholder: "Enter your password",
                            password: $password
                        ).focused($focusedField, equals: .password)
                            .submitLabel(.next)
                            .onSubmit { focusedField = .confirmPassword }
                        PasswordField(
                            label: "Confirm Password",
                            placeholder: "Enter your password",
                            password: $confirmPassword
                        ) .focused($focusedField, equals: .confirmPassword)
                            .submitLabel(.done)
                            .onSubmit { focusedField = nil }
                        // MARK: - Login Button (Fixed)
                        Button(action: validateForm) {
                            Text("Login")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(30)
                                .padding(.horizontal, 20)
                        }
                        // MARK: - NavigationLink (hidden)
                        NavigationLink(destination: LoginScreen(), isActive: $navigateToLogin) {
                            EmptyView()
                        }
                        // MARK: - Message
                        if !message.isEmpty {
                            Text(message)
                                .foregroundColor(message.contains("successful") ? .green : .red)
                                .padding(.top, 5)
                        }
                        
                    }
                    .padding(.horizontal, 16)
                    .padding(.bottom, 20)
                }
                .ignoresSafeArea(.keyboard, edges: .bottom)
                .scrollDismissesKeyboard(.interactively)
                
                
                
                Spacer()
            }
        }}

        // MARK: - Validation Logic
        private func validateForm() {
            if name.isEmpty || email.isEmpty || address.isEmpty || password.isEmpty {
                message = "Please fill all fields"
            } else if password.count < 6 {
                message = "Password must be at least 6 characters"
            } else {
                message = "Signup successful 🎉"
                            navigateToLogin = true
            }
        }
        }

// MARK: - Preview
#Preview {
    SignupScreen()
}
