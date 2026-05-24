//
//  EmailInputViewController.swift
//  OkPeriodAssignment
//
//  Created by Naushad Ali Khan on 25/05/26.
//


import UIKit

final class EmailInputViewController: UIViewController {
    
    private let emailInputView = EmailInputView()
    
    override func loadView() {
        self.view = emailInputView
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        emailInputView.delegate = self
        
        // Auto-focus keyboard on view launch for premium UX
        emailInputView.emailTextField.becomeFirstResponder()
    }
}

// MARK: - Actions Implementation
extension EmailInputViewController: EmailInputViewDelegate {
    
    func didTapContinue(with email: String) {
        // Form Validation Check
        guard !email.isEmpty, email.contains("@") else {
            // Simple validation alert if email layout is empty/malformed
            let alert = UIAlertController(title: "Invalid Email", message: "Please enter a valid email address.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
            return
        }
        
        // Transition cleanly to our Step 2 OTP Screen, passing down the entered text!
        let otpVC = OTPVerificationViewController(email: email)
        navigationController?.pushViewController(otpVC, animated: true)
    }
    
    func didTapBackButton() {
        navigationController?.popViewController(animated: true)
    }
}