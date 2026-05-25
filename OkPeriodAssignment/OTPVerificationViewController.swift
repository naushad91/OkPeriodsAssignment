//
//  OTPVerificationViewController.swift
//  OkPeriodAssignment
//
//  Created by Naushad Ali Khan on 25/05/26.
//


import UIKit
import FirebaseAuth

final class OTPVerificationViewController: UIViewController {
    
    private let targetEmail: String
    private lazy var verificationView = OTPVerificationView(targetEmail: targetEmail)
    
    init(email: String) {
        self.targetEmail = email
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func loadView() {
        self.view = verificationView
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        verificationView.delegate = self
        verificationView.otpInputView.delegate = self
        
        // Hide standard system navigation controller bar since we constructed a custom one
        navigationController?.setNavigationBarHidden(true, animated: false)
    }
}

// MARK: - Layout Actions Implementation
extension OTPVerificationViewController: OTPVerificationViewDelegate {
    
    func didTapVerifyButton(otp otpString: String) {
        OKAuthService.shared.verifyOTPToken(with: otpString) { [weak self] result in
            guard let self = self else { return }
            switch result {
            case .success(let authResult):
                print("🎉 Fully authenticated profile ID: \(authResult.user.uid)")
                
                // Display a beautiful final onboarding success overlay popup card
                let alert = UIAlertController(title: "Authenticated!", message: "Successfully verified profile on Firebase infrastructure.", preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "Enter Dashboard", style: .default))
                self.present(alert, animated: true)
                
            case .failure(let error):
                let alert = UIAlertController(title: "Invalid Token", message: error.localizedDescription, preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "Dismiss", style: .default))
                self.present(alert, animated: true)
            }
        }
    }
    func didTapResendCode() {
        print("Re-triggering validation code request...")
    }
    
    func didTapBackButton() {
        navigationController?.popViewController(animated: true)
    }
}

// MARK: - Live Capture Feedback Loops
extension OTPVerificationViewController: OKOTPInputViewDelegate {
    func otpInputView(_ view: OKOTPInputView, didChangeOTP otp: String) {
        // Track live entry if required
    }
    
    func otpInputView(_ view: OKOTPInputView, didCompleteOTP otp: String) {
        print("All boxes filled out seamlessly: \(otp). Executing check instantly.")
        didTapVerifyButton(otp: otp)
    }
}
