//
//  EmailInputView.swift
//  OkPeriodAssignment
//
//  Created by Naushad Ali Khan on 25/05/26.
//

import UIKit

protocol EmailInputViewDelegate: AnyObject {
    func didTapContinue(with email: String)
    func didTapBackButton()
}

final class EmailInputView: UIView {
    
    weak var delegate: EmailInputViewDelegate?
    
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
    
    private let containerStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.alignment = .fill
        stack.distribution = .fill
        stack.spacing = 24
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    private let atIconContainerView: UIView = {
        let container = UIView()
        container.translatesAutoresizingMaskIntoConstraints = false
        
        let iv = UIImageView()
        iv.image = UIImage(systemName: "at")
        iv.tintColor = UIColor(red: 0.52, green: 0.48, blue: 0.88, alpha: 1.0)
        // Use a slightly larger system font configuration to make the @ symbol look bigger inside the circle
        let config = UIImage.SymbolConfiguration(pointSize: 32, weight: .medium)
        iv.image = iv.image?.withConfiguration(config)
        iv.contentMode = .center
        
        iv.backgroundColor = UIColor(red: 0.93, green: 0.92, blue: 0.98, alpha: 1.0)
        iv.layer.cornerRadius = 45 // Half of 90 width/height = perfect circle
        iv.clipsToBounds = true
        iv.translatesAutoresizingMaskIntoConstraints = false
        
        container.addSubview(iv)
        
        // Constraint the actual icon inside its parent centering container
        NSLayoutConstraint.activate([
            iv.centerXAnchor.constraint(equalTo: container.centerXAnchor),
            iv.topAnchor.constraint(equalTo: container.topAnchor),
            iv.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            iv.widthAnchor.constraint(equalToConstant: 90),
            iv.heightAnchor.constraint(equalToConstant: 90)
        ])
        
        return container
    }()
    private let headingLabel: UILabel = {
        let label = UILabel()
        label.text = "Enter your email"
        label.font = .systemFont(ofSize: 32, weight: .bold)
        label.textColor = .black
        return label
    }()
    
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.text = "We’ll send a verification code to your inbox."
        label.font = .systemFont(ofSize: 16, weight: .regular)
        label.textColor = .secondaryLabel
        label.numberOfLines = 0
        return label
    }()
    
    // Custom container text field with padding and an icon
    let emailTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "name@example.com"
        tf.backgroundColor = UIColor(red: 0.96, green: 0.96, blue: 0.98, alpha: 1.0)
        tf.layer.cornerRadius = 28
        tf.keyboardType = .emailAddress
        tf.autocapitalizationType = .none
        tf.autocorrectionType = .no
        tf.font = .systemFont(ofSize: 16)
        
        // Setup leading envelope icon safely with padding
        let iconView = UIImageView(frame: CGRect(x: 20, y: 0, width: 20, height: 20))
        iconView.image = UIImage(systemName: "envelope")
        iconView.tintColor = .systemGray2
        iconView.contentMode = .scaleAspectFit
        
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 52, height: 20))
        paddingView.addSubview(iconView)
        
        tf.leftView = paddingView
        tf.leftViewMode = .always
        tf.translatesAutoresizingMaskIntoConstraints = false
        return tf
    }()
    
    private lazy var continueButton: OKAuthButton = {
        let themePurple = UIColor(red: 0.52, green: 0.48, blue: 0.88, alpha: 1.0)
        let btn = OKAuthButton(
            title: "Continue",
            icon: UIImage(systemName: "arrow.right"),
            backgroundColor: themePurple,
            textColor: .white
        )
        btn.configuration?.imagePlacement = .trailing
        btn.addTarget(self, action: #selector(continueTapped), for: .touchUpInside)
        return btn
    }()

    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .white
        setupLayout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupLayout() {
        addSubview(navigationBar)
        navigationBar.addSubview(backButton)
        navigationBar.addSubview(navTitleLabel)
        
        addSubview(containerStackView)
        // Add the container view instead of the raw image view
        containerStackView.addArrangedSubview(atIconContainerView)
        containerStackView.addArrangedSubview(headingLabel)
        containerStackView.addArrangedSubview(descriptionLabel)
        containerStackView.addArrangedSubview(emailTextField)
        containerStackView.addArrangedSubview(continueButton)
        
        NSLayoutConstraint.activate([
            // Custom Navigation Layout
            navigationBar.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor),
            navigationBar.leadingAnchor.constraint(equalTo: leadingAnchor),
            navigationBar.trailingAnchor.constraint(equalTo: trailingAnchor),
            navigationBar.heightAnchor.constraint(equalToConstant: 44),
            
            backButton.leadingAnchor.constraint(equalTo: navigationBar.leadingAnchor, constant: 16),
            backButton.centerYAnchor.constraint(equalTo: navigationBar.centerYAnchor),
            
            navTitleLabel.centerXAnchor.constraint(equalTo: navigationBar.centerXAnchor),
            navTitleLabel.centerYAnchor.constraint(equalTo: navigationBar.centerYAnchor),
            
            // Content Constraints
            containerStackView.topAnchor.constraint(equalTo: navigationBar.bottomAnchor, constant: 40),
            containerStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 24),
            containerStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -24),
            
            emailTextField.heightAnchor.constraint(equalToConstant: 56)
        ])
    }
    
    // MARK: - Selectors
    @objc private func backTapped() { delegate?.didTapBackButton() }
    @objc private func continueTapped() {
        let rawEmail = emailTextField.text ?? ""
        delegate?.didTapContinue(with: rawEmail.trimmingCharacters(in: .whitespacesAndNewlines))
    }
}
