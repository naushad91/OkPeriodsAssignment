//
//  OKOTPInputView.swift
//  OkPeriodAssignment
//
//  Created by Naushad Ali Khan on 25/05/26.
//

import UIKit

protocol OKOTPInputViewDelegate: AnyObject {
    func otpInputView(_ view: OKOTPInputView, didChangeOTP otp: String)
    func otpInputView(_ view: OKOTPInputView, didCompleteOTP otp: String)
}

final class OKOTPInputView: UIView, UITextFieldDelegate {
    
    weak var delegate: OKOTPInputViewDelegate?
    private let numberOfDigits = 6
    private var textFields: [UITextField] = []
    
    private let stackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.distribution = .fillEqually
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupView() {
        addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: topAnchor),
            stackView.bottomAnchor.constraint(equalTo: bottomAnchor),
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: trailingAnchor)
        ])
        
        createTextFields()
    }
    
    private func createTextFields() {
        for index in 0..<numberOfDigits {
            let field = UITextField()
            field.backgroundColor = UIColor.systemGray6
            field.textAlignment = .center
            field.font = .systemFont(ofSize: 24, weight: .bold)
            field.keyboardType = .numberPad
            field.layer.cornerRadius = 24 // Gives a clean circle/rounded appearance
            field.clipsToBounds = true
            field.delegate = self
            field.tag = index
            
            // Set content type for automatic SMS autofill verification
            field.textContentType = .oneTimeCode
            
            stackView.addArrangedSubview(field)
            textFields.append(field)
            
            // Fixed aspect ratio square constraint
            field.heightAnchor.constraint(equalTo: field.widthAnchor).isActive = true
        }
    }
    
    // MARK: - UITextFieldDelegate & Text Handling
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        guard let currentText = textField.text else { return true }
        
        // Handle Backspace deletion
        if string.isEmpty {
            textField.text = ""
            if textField.tag > 0 {
                textFields[textField.tag - 1].becomeFirstResponder()
            }
            notifyChange()
            return false
        }
        
        // Ensure only digits are typed
        guard CharacterSet.decimalDigits.isSuperset(of: CharacterSet(charactersIn: string)) else { return false }
        
        // Overwrite character if already filled or fill current
        if currentText.count >= 1 {
            textField.text = string
        } else {
            textField.text = string
        }
        
        // Auto shift cursor to the next box
        if textField.tag < numberOfDigits - 1 {
            textFields[textField.tag + 1].becomeFirstResponder()
        } else {
            textField.resignFirstResponder() // Last digit typed
        }
        
        notifyChange()
        return false
    }
    
    private func notifyChange() {
        let currentOTP = textFields.compactMap { $0.text }.joined()
        delegate?.otpInputView(self, didChangeOTP: currentOTP)
        
        if currentOTP.count == numberOfDigits {
            delegate?.otpInputView(self, didCompleteOTP: currentOTP)
        }
    }
    
    func getOTP() -> String {
        return textFields.compactMap { $0.text }.joined()
    }
}
