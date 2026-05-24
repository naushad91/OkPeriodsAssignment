//
//  OK3DLogoView.swift.swift
//  OkPeriodAssignment
//
//  Created by Naushad Ali Khan on 25/05/26.
//

import UIKit

final class OK3DLogoView: UIView {
    
    // MARK: - UI Components
    private let whiteSquircleView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.layer.cornerRadius = 44 // Smooth, rounded 3D squircle corners
        
        // --- 3D Depth Layer Configuration ---
        // Layer 1: Soft Outer Shadow (Elevates the box off the background gradient)
        view.layer.shadowColor = UIColor(red: 0.74, green: 0.68, blue: 0.78, alpha: 1.0).cgColor
        view.layer.shadowOffset = CGSize(width: 0, height: 16)
        view.layer.shadowOpacity = 0.45
        view.layer.shadowRadius = 20
        
        // Layer 2: Subtle border outline to simulate a 3D bevel edge/lip
        view.layer.borderColor = UIColor.white.withAlphaComponent(0.8).cgColor
        view.layer.borderWidth = 1.5
        
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    // A secondary layer tracking directly behind the squircle to create an "extrusion shadow"
    private let extrusionDepthView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(red: 0.90, green: 0.85, blue: 0.93, alpha: 1.0)
        view.layer.cornerRadius = 44
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    // Loading your real asset image directly inside the box container
    private let logoImageView: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(named: "logo") // Matches your asset file name
        iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupLayout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Setup Layout
    private func setupLayout() {
        addSubview(extrusionDepthView)
        addSubview(whiteSquircleView)
        whiteSquircleView.addSubview(logoImageView)
        
        NSLayoutConstraint.activate([
            // 1. Base component footprint container layout
            topAnchor.constraint(equalTo: whiteSquircleView.topAnchor),
            bottomAnchor.constraint(equalTo: whiteSquircleView.bottomAnchor),
            leadingAnchor.constraint(equalTo: whiteSquircleView.leadingAnchor),
            trailingAnchor.constraint(equalTo: whiteSquircleView.trailingAnchor),
            
            // 2. White 3D Squircle Dimensions (160x160)
            whiteSquircleView.widthAnchor.constraint(equalToConstant: 160),
            whiteSquircleView.heightAnchor.constraint(equalToConstant: 160),
            whiteSquircleView.centerXAnchor.constraint(equalTo: centerXAnchor),
            whiteSquircleView.centerYAnchor.constraint(equalTo: centerYAnchor),
            
            // 3. Extrusion Shadow Layer tracking
            extrusionDepthView.topAnchor.constraint(equalTo: whiteSquircleView.topAnchor, constant: 6),
            extrusionDepthView.leadingAnchor.constraint(equalTo: whiteSquircleView.leadingAnchor),
            extrusionDepthView.trailingAnchor.constraint(equalTo: whiteSquircleView.trailingAnchor),
            extrusionDepthView.bottomAnchor.constraint(equalTo: whiteSquircleView.bottomAnchor, constant: 6),
            
            // 4. Center the logo image with optimized tight padding (140x140)
            logoImageView.centerXAnchor.constraint(equalTo: whiteSquircleView.centerXAnchor),
            logoImageView.centerYAnchor.constraint(equalTo: whiteSquircleView.centerYAnchor),
            logoImageView.widthAnchor.constraint(equalToConstant: 220), // Increased from 114 to maximize size
            logoImageView.heightAnchor.constraint(equalToConstant: 220) // Increased from 114 to maximize size
        ])
    }
}
