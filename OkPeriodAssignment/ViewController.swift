//
//  ViewController.swift
//  OkPeriodAssignment
//
//  Created by Naushad Ali Khan on 25/05/26.
//

import UIKit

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
        print("Triggering Google Auth flow...")
        // Next step will integrate Firebase Google sign-in logic here
    }
    
    func didTapEmailSignIn() {
        print("Triggering Email OTP flow...")
        // Next step will push the Email/OTP input screen from here
    }
    
    func didTapCreateAccount() {
        print("Redirecting to signup...")
    }
}
