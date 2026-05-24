//
//  AuthWelcomeView.swift
//  OkPeriodAssignment
//
//  Created by Naushad Ali Khan on 25/05/26.
//

import UIKit

protocol AuthWelcomeViewDelegate: AnyObject {
    func didTapGoogleSignIn()
    func didTapEmailSignIn()
    func didTapCreateAccount()
}

final class AuthWelcomeView: UIView {
    
    weak var delegate: AuthWelcomeViewDelegate?
    
    // MARK: - UI Components
    private let containerStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.alignment = .fill
        stack.distribution = .fill
        stack.spacing = 24
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    private let topIconImageView: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(systemName: "heart.text.square.fill") // Replace with custom heart asset if available
        let tintColor = UIColor(red: 0.55, green: 0.50, blue: 0.85, alpha: 1.0) // Soft Purple
        iv.tintColor = tintColor
        iv.contentMode = .scaleAspectFit
        return iv
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Welcome Back"
        label.font = .systemFont(ofSize: 32, weight: .bold)
        label.textColor = UIColor(red: 0.25, green: 0.23, blue: 0.45, alpha: 1.0) // Deep dark purple
        label.textAlignment = .center
        return label
    }()
    
    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Secure authentication for your\nwellness journey."
        label.font = .systemFont(ofSize: 16, weight: .regular)
        label.textColor = .secondaryLabel
        label.textAlignment = .center
        label.numberOfLines = 2
        return label
    }()
    
    private let centerIllustrationImageView: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(named: "wellness")
        iv.contentMode = .scaleAspectFill
        iv.layer.cornerRadius = 32
        iv.clipsToBounds = true
        return iv
    }()
    
    // Reusable Custom Buttons
    private lazy var googleButton: OKAuthButton = {
        let btn = OKAuthButton(
            title: "Continue with Google",
            icon: UIImage(named: "google_logo")?.withRenderingMode(.alwaysOriginal),
            backgroundColor: .white,
            textColor: .black,
            hasBorder: true
        )
        btn.addTarget(self, action: #selector(googleTapped), for: .touchUpInside)
        return btn
    }()
    
    private lazy var emailButton: OKAuthButton = {
        let themePurple = UIColor(red: 0.52, green: 0.48, blue: 0.88, alpha: 1.0)
        let btn = OKAuthButton(
            title: "Continue with Email",
            icon: UIImage(systemName: "envelope.fill"),
            backgroundColor: themePurple,
            textColor: .white
        )
        btn.addTarget(self, action: #selector(emailTapped), for: .touchUpInside)
        return btn
    }()
    
    private lazy var createAccountButton: UIButton = {
        let btn = UIButton(type: .system)
        let normalText = "New here? "
        let actionText = "Create an account"
        
        let attrs: [NSAttributedString.Key: Any] = [.font: UIFont.systemFont(ofSize: 15, weight: .regular), .foregroundColor: UIColor.label]
        let boldAttrs: [NSAttributedString.Key: Any] = [.font: UIFont.systemFont(ofSize: 15, weight: .bold), .foregroundColor: UIColor(red: 0.52, green: 0.48, blue: 0.88, alpha: 1.0)]
        
        let attributedString = NSMutableAttributedString(string: normalText, attributes: attrs)
        attributedString.append(NSAttributedString(string: actionText, attributes: boldAttrs))
        
        btn.setAttributedTitle(attributedString, for: .normal)
        btn.addTarget(self, action: #selector(createAccountTapped), for: .touchUpInside)
        return btn
    }()

    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = UIColor(red: 0.97, green: 0.97, blue: 0.99, alpha: 1.0) // Off-white canvas tint
        setupLayout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Setup
    private func setupLayout() {
        addSubview(containerStackView)
        
        // Add components to layout container
        containerStackView.addArrangedSubview(topIconImageView)
        containerStackView.addArrangedSubview(titleLabel)
        containerStackView.addArrangedSubview(subtitleLabel)
        containerStackView.addArrangedSubview(centerIllustrationImageView)
        containerStackView.addArrangedSubview(googleButton)
        containerStackView.addArrangedSubview(emailButton)
        containerStackView.addArrangedSubview(createAccountButton)
        
        // Set up explicit framing details using Auto Layout Constraints
        NSLayoutConstraint.activate([
            containerStackView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 20),
            containerStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 24),
            containerStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -24),
            containerStackView.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor, constant: -20),
            
            topIconImageView.heightAnchor.constraint(equalToConstant: 60),
            centerIllustrationImageView.heightAnchor.constraint(equalTo: heightAnchor, multiplier: 0.32)
        ])
    }
    
    // MARK: - Actions
    @objc private func googleTapped() { delegate?.didTapGoogleSignIn() }
    @objc private func emailTapped() { delegate?.didTapEmailSignIn() }
    @objc private func createAccountTapped() { delegate?.didTapCreateAccount() }
}
