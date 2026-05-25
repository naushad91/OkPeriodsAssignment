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
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // Hide the native navigation bar so only your custom button shows
        navigationController?.setNavigationBarHidden(true, animated: animated)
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
    
    // ✅ This method is now perfectly synced with your protocol signature
    func didTapContinue(with email: String) {
        // 1. Sanity check validation rules
        guard !email.isEmpty, email.contains("@") else {
            let alert = UIAlertController(title: "Invalid Email", message: "Please enter a valid email address.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            self.present(alert, animated: true)
            return
        }
        
        // 2. Trigger our native free-tier sandbox OTP generator link
        OKAuthService.shared.initiateEmailOTPFlow(for: email) { [weak self] result in
            guard let self = self else { return }
            
            switch result {
            case .success:
                print("📩 Sandbox OTP initialized successfully!")
                // Forward state push instantly to your 6-box input panel layout
                let otpVC = OTPVerificationViewController(email: email)
                self.navigationController?.pushViewController(otpVC, animated: true)
                
            case .failure(let error):
                print("❌ Handshake error: \(error.localizedDescription)")
                let alert = UIAlertController(title: "Dispatch Failed", message: error.localizedDescription, preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "OK", style: .default))
                self.present(alert, animated: true)
            }
        }
    }
    
    func didTapBackButton() {
        navigationController?.popViewController(animated: true)
    }
}
