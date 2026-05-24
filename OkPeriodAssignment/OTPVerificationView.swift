//
//  OTPVerificationView.swift
//  OkPeriodAssignment
//
//  Created by Naushad Ali Khan on 25/05/26.
//

import UIKit

protocol OTPVerificationViewDelegate: AnyObject {
    func didTapVerifyButton(otp: String)
    func didTapResendCode()
    func didTapBackButton()
}

final class OTPVerificationView: UIView {
    
    weak var delegate: OTPVerificationViewDelegate?
    
    // MARK: - UI Components
    private let navigationBar: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private lazy var backButton: UIButton = {
        let btn = UIButton(type: .system)
        btn.setImage(UIImage(systemName: "arrow.left"), for: .normal)
        btn.tintColor = UIColor(red: 0.25, green: 0.23, blue: 0.45, alpha: 1.0)
        btn.addTarget(self, action: #selector(backTapped), for: .touchUpInside)
        btn.translatesAutoresizingMaskIntoConstraints = false
        return btn
    }()
    
    private let navTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Stop the Period Pain"
        label.font = .systemFont(ofSize: 18, weight: .bold)
        label.textColor = UIColor(red: 0.25, green: 0.23, blue: 0.45, alpha: 1.0)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let contentScrollView: UIScrollView = {
        let sv = UIScrollView()
        sv.showsVerticalScrollIndicator = false
        sv.translatesAutoresizingMaskIntoConstraints = false
        return sv
    }()
    
    private let containerStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.alignment = .fill
        stack.distribution = .fill
        stack.spacing = 24
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    private let mailIconImageView: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(systemName: "envelope.badge.shield.half.filled") // Modern iOS security mail graphic
        iv.tintColor = UIColor(red: 0.52, green: 0.48, blue: 0.88, alpha: 1.0)
        iv.contentMode = .scaleAspectFit
        return iv
    }()
    
    private let headingLabel: UILabel = {
        let label = UILabel()
        label.text = "Verify Code"
        label.font = .systemFont(ofSize: 30, weight: .bold)
        label.textAlignment = .center
        label.textColor = .black
        return label
    }()
    
    private let emailDescriptionLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()
    
    // Using our newly created reusable custom input view component
    let otpInputView = OKOTPInputView()
    
    private let timerLabel: UILabel = {
        let label = UILabel()
        label.text = "⏰ Resend in 22s"
        label.font = .systemFont(ofSize: 14, weight: .medium)
        label.textColor = UIColor(red: 0.52, green: 0.48, blue: 0.88, alpha: 1.0)
        label.textAlignment = .center
        return label
    }()
    
    private lazy var verifyButton: OKAuthButton = {
        let themePurple = UIColor(red: 0.52, green: 0.48, blue: 0.88, alpha: 1.0)
        let btn = OKAuthButton(
            title: "Verify",
            icon: UIImage(systemName: "arrow.right"),
            backgroundColor: themePurple,
            textColor: .white
        )
        // Flip image alignment so arrow points outward at the trailing side
        btn.configuration?.imagePlacement = .trailing
        btn.addTarget(self, action: #selector(verifyTapped), for: .touchUpInside)
        return btn
    }()
    
    // Custom Enterprise Badge card block
    private let secureBadgeView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(red: 0.98, green: 0.98, blue: 1.0, alpha: 1.0)
        view.layer.cornerRadius = 24
        view.layer.borderWidth = 1
        view.layer.borderColor = UIColor.systemGray6.cgColor
        view.translatesAutoresizingMaskIntoConstraints = false
        
        let icon = UIImageView(image: UIImage(systemName: "shield.checkmark.fill"))
        icon.tintColor = UIColor(red: 0.92, green: 0.65, blue: 0.60, alpha: 1.0)
        icon.contentMode = .scaleAspectFit
        icon.translatesAutoresizingMaskIntoConstraints = false
        
        let title = UILabel()
        title.text = "Secure Verification"
        title.font = .systemFont(ofSize: 14, weight: .bold)
        title.textColor = .label
        
        let desc = UILabel()
        desc.text = "We've sent a unique code to protect your wellness data and profile."
        desc.font = .systemFont(ofSize: 12, weight: .regular)
        desc.textColor = .secondaryLabel
        desc.numberOfLines = 0
        
        let stack = UIStackView(arrangedSubviews: [title, desc])
        stack.axis = .vertical
        stack.spacing = 2
        stack.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(icon)
        view.addSubview(stack)
        
        NSLayoutConstraint.activate([
            icon.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            icon.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            icon.widthAnchor.constraint(equalToConstant: 24),
            icon.heightAnchor.constraint(equalToConstant: 24),
            
            stack.leadingAnchor.constraint(equalTo: icon.trailingAnchor, constant: 12),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            stack.topAnchor.constraint(equalTo: view.topAnchor, constant: 16),
            stack.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -16)
        ])
        
        return view
    }()

    // MARK: - Init
    init(targetEmail: String) {
        super.init(frame: .zero)
        backgroundColor = .white
        configureEmailLabel(email: targetEmail)
        setupLayout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configureEmailLabel(email: String) {
        let normalAttrs: [NSAttributedString.Key: Any] = [.font: UIFont.systemFont(ofSize: 15, weight: .regular), .foregroundColor: UIColor.secondaryLabel]
        let emailAttrs: [NSAttributedString.Key: Any] = [.font: UIFont.systemFont(ofSize: 15, weight: .bold), .foregroundColor: UIColor(red: 0.35, green: 0.32, blue: 0.65, alpha: 1.0)]
        
        let attributedString = NSMutableAttributedString(string: "Enter the 6-digit code sent to\n", attributes: normalAttrs)
        attributedString.append(NSAttributedString(string: email, attributes: emailAttrs))
        emailDescriptionLabel.attributedText = attributedString
    }
    
    private func setupLayout() {
        addSubview(navigationBar)
        navigationBar.addSubview(backButton)
        navigationBar.addSubview(navTitleLabel)
        
        addSubview(contentScrollView)
        contentScrollView.addSubview(containerStackView)
        
        containerStackView.addArrangedSubview(mailIconImageView)
        containerStackView.addArrangedSubview(headingLabel)
        containerStackView.addArrangedSubview(emailDescriptionLabel)
        containerStackView.addArrangedSubview(otpInputView)
        containerStackView.addArrangedSubview(timerLabel)
        containerStackView.addArrangedSubview(verifyButton)
        containerStackView.addArrangedSubview(secureBadgeView)
        
        NSLayoutConstraint.activate([
            // Navigation Bar constraints
            navigationBar.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor),
            navigationBar.leadingAnchor.constraint(equalTo: leadingAnchor),
            navigationBar.trailingAnchor.constraint(equalTo: trailingAnchor),
            navigationBar.heightAnchor.constraint(equalToConstant: 44),
            
            backButton.leadingAnchor.constraint(equalTo: navigationBar.leadingAnchor, constant: 16),
            backButton.centerYAnchor.constraint(equalTo: navigationBar.centerYAnchor),
            
            navTitleLabel.centerXAnchor.constraint(equalTo: navigationBar.centerXAnchor),
            navTitleLabel.centerYAnchor.constraint(equalTo: navigationBar.centerYAnchor),
            
            // Content Scrolling Layout
            contentScrollView.topAnchor.constraint(equalTo: navigationBar.bottomAnchor),
            contentScrollView.leadingAnchor.constraint(equalTo: leadingAnchor),
            contentScrollView.trailingAnchor.constraint(equalTo: trailingAnchor),
            contentScrollView.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            containerStackView.topAnchor.constraint(equalTo: contentScrollView.topAnchor, constant: 20),
            containerStackView.leadingAnchor.constraint(equalTo: contentScrollView.leadingAnchor, constant: 24),
            containerStackView.trailingAnchor.constraint(equalTo: contentScrollView.trailingAnchor, constant: -24),
            containerStackView.bottomAnchor.constraint(equalTo: contentScrollView.bottomAnchor, constant: -20),
            containerStackView.widthAnchor.constraint(equalTo: contentScrollView.widthAnchor, constant: -48),
            
            mailIconImageView.heightAnchor.constraint(equalToConstant: 80)
        ])
    }
    
    // MARK: - Handlers
    @objc private func backTapped() { delegate?.didTapBackButton() }
    @objc private func verifyTapped() { delegate?.didTapVerifyButton(otp: otpInputView.getOTP()) }
}
