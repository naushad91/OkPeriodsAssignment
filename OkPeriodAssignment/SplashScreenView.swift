//
//  SplashScreenView.swift
//  OkPeriodAssignment
//
//  Created by Naushad Ali Khan on 25/05/26.
//
import UIKit

final class SplashScreenView: UIView {
    
    // MARK: - UI Components
    private let gradientLayer = CAGradientLayer()
    
    private let containerStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.alignment = .center
        stack.distribution = .fill
        stack.spacing = 28
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    // Custom native 3D component built in Step 1
    private let logoComponent = OK3DLogoView()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "A Sanctuary for Comfort"
        label.font = .systemFont(ofSize: 26, weight: .bold)
        label.textColor = UIColor(red: 0.32, green: 0.25, blue: 0.60, alpha: 1.0) // Deep luxury purple
        label.textAlignment = .center
        return label
    }()
    
    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Nurturing your cycle, naturally."
        label.font = .systemFont(ofSize: 16, weight: .regular)
        label.textColor = .secondaryLabel
        label.textAlignment = .center
        return label
    }()
    
    // Gradient Progress Loading Bar
    private let trackBarView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor.systemGray6.withAlphaComponent(0.5)
        view.layer.cornerRadius = 3
        view.clipsToBounds = true
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let progressBarFillView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(red: 0.55, green: 0.48, blue: 0.90, alpha: 1.0) // Soft lavender-purple
        view.layer.cornerRadius = 3
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    // Professional Signature Footer Configuration
    private let footerStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.alignment = .center
        stack.distribution = .fill
        stack.spacing = 4
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    private let prefixFooterLabel: UILabel = {
        let label = UILabel()
        label.text = "© 2026 Made with"
        label.font = .systemFont(ofSize: 12, weight: .regular)
        label.textColor = .systemGray2
        return label
    }()
    
    private let heartIconImageView: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(systemName: "heart.fill")
        iv.tintColor = UIColor(red: 0.98, green: 0.49, blue: 0.58, alpha: 1.0) // Accent pink matching the logo
        iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    private let suffixFooterLabel: UILabel = {
        let label = UILabel()
        label.text = "by Naushad"
        label.font = .systemFont(ofSize: 12, weight: .medium)
        label.textColor = .systemGray
        return label
    }()
    
    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupGradientBackground()
        setupLayout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        // Ensure gradient smoothly covers phone bounds during screen configuration changes
        gradientLayer.frame = bounds
    }
    
    // MARK: - Setup
    private func setupGradientBackground() {
        // High fidelity pastel gradient mapping matching your screenshot frame perfectly
        gradientLayer.colors = [
            UIColor(red: 0.93, green: 0.92, blue: 0.98, alpha: 1.0).cgColor, // Top lavender tint
            UIColor(red: 0.99, green: 0.94, blue: 0.94, alpha: 1.0).cgColor, // Middle clean flesh-pink tint
            UIColor(red: 0.98, green: 0.88, blue: 0.84, alpha: 1.0).cgColor  // Bottom soft warm amber tint
        ]
        gradientLayer.locations = [0.0, 0.5, 1.0]
        layer.insertSublayer(gradientLayer, at: 0)
    }
    
    private func setupLayout() {
        addSubview(containerStackView)
        addSubview(trackBarView)
        trackBarView.addSubview(progressBarFillView)
        
        // Assemble footer elements cleanly
        addSubview(footerStackView)
        footerStackView.addArrangedSubview(prefixFooterLabel)
        footerStackView.addArrangedSubview(heartIconImageView)
        footerStackView.addArrangedSubview(suffixFooterLabel)
        
        containerStackView.addArrangedSubview(logoComponent)
        containerStackView.addArrangedSubview(titleLabel)
        containerStackView.addArrangedSubview(subtitleLabel)
        
        // Custom explicit layout distribution constraints
        NSLayoutConstraint.activate([
            containerStackView.centerXAnchor.constraint(equalTo: centerXAnchor),
            containerStackView.centerYAnchor.constraint(equalTo: centerYAnchor, constant: -40),
            containerStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 32),
            containerStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -32),
            
            // Progress Track Constraints (Centered near the bottom of the screen layout frame)
            trackBarView.centerXAnchor.constraint(equalTo: centerXAnchor),
            trackBarView.bottomAnchor.constraint(equalTo: footerStackView.topAnchor, constant: -32),
            trackBarView.widthAnchor.constraint(equalToConstant: 200),
            trackBarView.heightAnchor.constraint(equalToConstant: 6),
            
            // Progress Fill Constraints (Initial width state)
            progressBarFillView.topAnchor.constraint(equalTo: trackBarView.topAnchor),
            progressBarFillView.bottomAnchor.constraint(equalTo: trackBarView.bottomAnchor),
            progressBarFillView.leadingAnchor.constraint(equalTo: trackBarView.leadingAnchor),
            progressBarFillView.widthAnchor.constraint(equalToConstant: 40),
            
            // Signature Row Fixed Icon Square Constraints
            heartIconImageView.widthAnchor.constraint(equalToConstant: 14),
            heartIconImageView.heightAnchor.constraint(equalToConstant: 14),
            
            // Anchor footer layout at the absolute bottom baseline safe zone boundary
            footerStackView.centerXAnchor.constraint(equalTo: centerXAnchor),
            footerStackView.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor, constant: -16)
        ])
    }
}
