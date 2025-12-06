//
//  LoginView.swift
//  FinalProject
//
//  Created by Timothy Petrik on 11/27/25.
//

import SwiftUI
// This code assumes Asset catalog has an image file named "logo"
// also assumes that the first View returned after successful login is called "ListView"
// After pasting this, be sure you update the "App" file so that it loads
// LoginView as the first View.
import Firebase
import FirebaseAuth

struct LoginView: View {
    enum Field {
        case email, password
    }
    
    @State private var email = ""
    @State private var password = ""
    @State private var showingAlert = false
    @State private var alertMessage = ""
    @State private var buttonsDisabled = true
    @State private var isAuthenticated: Bool = Auth.auth().currentUser != nil
    @State private var didAttachListener = false
    @FocusState private var focusField: Field?
    
    var body: some View {
        Group {
            if isAuthenticated {
                MainTabView()
                    .onAppear { print("[LoginView] Showing MainTabView (isAuthenticated=true)") }
            } else {
                VStack {
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .padding()
                    
                    Group {
                        TextField("E-mail", text: $email)
                            .keyboardType(.emailAddress)
                            .autocorrectionDisabled()
                            .textInputAutocapitalization(.never)
                            .submitLabel(.next)
                            .focused($focusField, equals: .email)
                            .onSubmit { focusField = .password }
                            .onChange(of: email) { enableButtons() }
                        
                        SecureField("Password", text: $password)
                            .textInputAutocapitalization(.never)
                            .submitLabel(.done)
                            .focused($focusField, equals: .password)
                            .onSubmit { focusField = nil }
                            .onChange(of: password) { enableButtons() }
                    }
                    .textFieldStyle(.roundedBorder)
                    .overlay {
                        RoundedRectangle(cornerRadius: 5)
                            .stroke(.gray.opacity(0.5), lineWidth: 2)
                    }
                    .padding(.horizontal)
                    
                    HStack {
                        Button { register() } label: { Text("Sign Up") }
                            .padding(.trailing)
                        Button { login() } label: { Text("Log In") }
                            .padding(.leading)
                    }
                    .disabled(buttonsDisabled)
                    .buttonStyle(.borderedProminent)
                    .font(.title2)
                    .padding(.top)
                }
                .onAppear { print("[LoginView] Showing Login UI (isAuthenticated=false)") }
                .alert(alertMessage, isPresented: $showingAlert) {
                    Button("OK", role: .cancel) {}
                }
            }
        }
        .onAppear {
            guard !didAttachListener else { return }
            didAttachListener = true
            Auth.auth().addStateDidChangeListener { _, user in
                print("[LoginView] Auth state changed. user is \(user == nil ? "nil" : "present")")
                withAnimation { isAuthenticated = (user != nil) }
            }
        }
    }
    
    func clearFields() {
        email = ""
        password = ""
    }
    
    func enableButtons() {
        let emailIsGood = email.count >= 6 && email.contains("@")
        let passwordIsGood = password.count >= 6
        buttonsDisabled = !(emailIsGood && passwordIsGood)
    }
    
    func register() {
        Auth.auth().createUser(withEmail: email, password: password) { result, error in
            if let error = error { // login error occurred
                print("😡 SIGN-UP ERROR: \(error.localizedDescription)")
                alertMessage = "SIGN-UP ERROR: \(error.localizedDescription)"
                showingAlert = true
            } else {
                print("😎 Registration success!")
                clearFields()
                isAuthenticated = true
                print("[LoginView] Auth success -> isAuthenticated set to true")
            }
        }
    }
    
    func login() {
        Auth.auth().signIn(withEmail: email, password: password) { result, error in
            if let error = error { // login error occurred
                print("😡 LOGIN ERROR: \(error.localizedDescription)")
                alertMessage = "LOGIN ERROR: \(error.localizedDescription)"
                showingAlert = true
            } else {
                print("🪵 Login Successful!")
                clearFields()
                isAuthenticated = true
                print("[LoginView] Auth success -> isAuthenticated set to true")
            }
        }
    }
}

#Preview {
    LoginView()
}
