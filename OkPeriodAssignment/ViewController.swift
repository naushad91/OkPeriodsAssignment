//
//  ViewController.swift
//  OkPeriodAssignment
//
//  Created by Naushad Ali Khan on 25/05/26.
//

import UIKit
import FirebaseAuth

class ViewController: UIViewController {

    private let welcomeView = AuthWelcomeView()

    override func loadView() {
        // Swapping out the generic blank view with our programmatic view layout
        self.view = welcomeView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        welcomeView.delegate = self
    }
}

// MARK: - Auth Actions Implementation
extension ViewController: AuthWelcomeViewDelegate {
    
    func didTapGoogleSignIn() {
        print("Starting Google Auth process...")
        
        // Pass our view controller context into the service to present the web popup safely
        OKAuthService.shared.signInWithGoogle(from: self) { [weak self] (result: Result<AuthDataResult, Error>) in
            guard let self = self else { return }
            
            switch result {
            case .success(let authResult):
                let userEmail = authResult.user.email ?? "Unknown User"
                print("🎉 Firebase Connection Successful! Signed in as: \(userEmail)")
                
                // Show a clean success layout response alert
                let alert = UIAlertController(title: "Success!", message: "Successfully logged into Firebase as \(userEmail)", preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "Awesome", style: .default))
                self.present(alert, animated: true)
                
            case .failure(let error):
                print("❌ Google Sign-In Error: \(error.localizedDescription)")
                
                let alert = UIAlertController(title: "Auth Failed", message: error.localizedDescription, preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "OK", style: .default))
                self.present(alert, animated: true)
            }
        }
    }
    
    func didTapEmailSignIn() {
        let emailInputVC = EmailInputViewController()
        navigationController?.pushViewController(emailInputVC, animated: true)
    }
    
    func didTapCreateAccount() {
        print("Create account tapped...")
    }
}

