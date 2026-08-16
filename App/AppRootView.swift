//
//  AppRootView.swift
//  MBITracker
//
//  Created by Jogender Singh on 15/08/26.
//

import SwiftUI
import FirebaseAuth

struct AppRootView: View {
    @State private var isLoggedIn: Bool = Auth.auth().currentUser != nil
    @State private var authHandle: AuthStateDidChangeListenerHandle?
    
    var body: some View {
        NavigationStack {
            Group {
                if isLoggedIn {
                    UserDetailsView()
                } else {
                    LoginView()
                }
            }
            .onAppear {
                // Listen to auth state changes
                authHandle = Auth.auth().addStateDidChangeListener { _, user in
                    isLoggedIn = (user != nil)
                }
            }
            .onDisappear {
                if let handle = authHandle {
                    Auth.auth().removeStateDidChangeListener(handle)
                    authHandle = nil
                }
            }
        }
    }
}

#Preview {
    AppRootView()
}
