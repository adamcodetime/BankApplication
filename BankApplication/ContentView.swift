//
//  ContentView.swift
//  BankApplication
//
//  Created by Adam Towfek on 05/06/2026.
//

import SwiftUI

enum AppState {
    case home_screen
    case login
    case main_screen
}

struct ContentView: View {
    @State private var DEBUG: Bool = false
    
    @State private var username_admin: String = "admin"
    @State private var password_admin: String = "admin"
    @State private var currentScreen: AppState = .main_screen
    @State private var username_input: String = ""
    @State private var password_input: String = ""
    
    // Tracks the current active tab inside the Home panel
    @State private var selectedTab: Int = 0
    
    var body: some View {
        Group {
            switch currentScreen {
            case .main_screen:
                mainMenuView
            case .login:
                loginView
            case .home_screen:
                homeView
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    var mainMenuView: some View {
        VStack {
            Text("Bankly")
                .font(.title)
            Text("Login to get started!")
                .font(.headline)
            Button("Login") {
                currentScreen = .login
            }
            .buttonStyle(.borderedProminent)
            .tint(.blue) // Replaced custom color extension fallback for preview compilation
            .foregroundStyle(.white)
            Text("V 0.5.1 Alpha")
                .font(.footnote)
        }
    }
    
    var loginView: some View {
        VStack {
            Text("Login")
                .font(.title)
            HStack {
                TextField("Username", text: $username_input)
                    .frame(width: 120)
                    .textFieldStyle(.roundedBorder)
                    .tint(.yellow)
                    #if os(iOS)
                    .textInputAutocapitalization(.never)
                    #endif
                    .autocorrectionDisabled(true)
                
                SecureField("Password", text: $password_input)
                    .frame(width: 120)
                    .textFieldStyle(.roundedBorder)
                    .tint(.yellow)
                    #if os(iOS)
                    .textInputAutocapitalization(.never)
                    #endif
                    .autocorrectionDisabled(true)
            }
            .onSubmit {
                checkLoginAuth()
            }

            if DEBUG {
                VStack(alignment: .leading) {
                    Text("Username Input:-")
                        .foregroundColor(.gray)
                    Text(username_input)
                        .foregroundColor(.gray)

                    Text("Password Input:-")
                        .foregroundColor(.gray)
                    Text(password_input)
                        .foregroundColor(.gray)
                }
            }

            Button("Submit") {
                checkLoginAuth()
            }
            .buttonStyle(.borderedProminent)
            .tint(.blue)
            .foregroundStyle(.white)

            Button("Go back") {
                currentScreen = .main_screen
            }
            .buttonStyle(.borderedProminent)
            .tint(.gray)
            .foregroundStyle(.white)
        }
    }
    
    var homeView: some View {
        ZStack(alignment: .bottom) {
            // 1. Dynamic Tab Views Container
            Group {
                if selectedTab == 0 {
                    // Home Tab Screen
                    VStack {
                        HomeTabView()
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if selectedTab == 1 {
                    AccountOptionsTabView(
                        currentScreen: $currentScreen,
                        usernameInput: $username_input,
                        passwordInput: $password_input
                    )
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            
            // 2. Liquid Glass Tab Bar (iOS Only)
            #if os(iOS)
            HStack(spacing: 60) {
                Button(action: { selectedTab = 0 }) {
                    Image(systemName: "house.fill")
                        .font(.title2)
                        .foregroundStyle(selectedTab == 0 ? .yellow : .secondary)
                }
                
                Button(action: { selectedTab = 1 }) {
                    Image(systemName: "rectangle.portrait.and.arrow.right.fill")
                        .font(.title2)
                        .foregroundStyle(selectedTab == 1 ? .yellow : .secondary)
                }
            }
            .padding(.vertical, 14)
            .padding(.horizontal, 35)
            .background(.ultraThinMaterial, in: Capsule())
            .shadow(color: .black.opacity(0.15), radius: 10, x: 0, y: 8)
            .padding(.bottom, 24)
            #endif
        }
        // 3. Native Segments Bar (macOS Only)
        #if os(macOS)
        .safeAreaInset(edge: .bottom) {
            Picker("", selection: $selectedTab) {
                Text("Home").tag(0)
                Text("Account Options").tag(1)
            }
            .pickerStyle(.segmented)
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color("HomeTab"))
        }
        #endif
    }
    
    func checkLoginAuth() {
        if username_input == username_admin && password_input == password_admin {
            print("Login Authenticated, moving to home page")
            currentScreen = .home_screen
        }
    }
}

// 1. HOME TAB SCREEN
struct HomeTabView: View {
    var body: some View {
        VStack {
            Text("Home View")
                .font(.title)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// 2. ACCOUNT OPTIONS TAB SCREEN
struct AccountOptionsTabView: View {
    // We pass a binding here so this subview can change the screen state of ContentView
    @Binding var currentScreen: AppState
    @Binding var usernameInput: String
    @Binding var passwordInput: String
    
    @State private var showLogoutAlert = false
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Account Options")
                .font(.title)
            
            Button("Log Out", role: .destructive) {
                showLogoutAlert = true
            }
            .buttonStyle(.borderedProminent)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        
        .alert("Log Out", isPresented: $showLogoutAlert) {
            Button("Log Out", role: .destructive) {
                currentScreen = .main_screen
                usernameInput = ""
                passwordInput = ""
            }
            Button("Cancel", role: .cancel) { }
        } message: {
            Text("Are you sure you want to log out of Bankly?")
        }
    }
}

#Preview {
    ContentView()
}
