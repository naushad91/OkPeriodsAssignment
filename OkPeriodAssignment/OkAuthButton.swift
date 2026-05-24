//
//  OkAuthButton.swift
//  OkPeriodAssignment
//
//  Created by Naushad Ali Khan on 25/05/26.
//

import UIKit

final class OKAuthButton: UIButton {
    
    // MARK: - Initializer
    init(title: String, icon: UIImage?, backgroundColor: UIColor, textColor: UIColor, hasBorder: Bool = false) {
        super.init(frame: .zero)
        
        // Configuration
        var config = UIButton.Configuration.filled()
        config.title = title
        config.image = icon
        config.imagePadding = 12
        config.imagePlacement = .leading
        config.baseBackgroundColor = backgroundColor
        config.baseForegroundColor = textColor
        
        // Text styling
        config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
            var outgoing = incoming
            outgoing.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
            return outgoing
        }
        
        self.configuration = config
        self.layer.cornerRadius = 28 // Yields perfectly rounded capsules at 56 height
        self.layer.masksToBounds = true
        self.translatesAutoresizingMaskIntoConstraints = false
        
        // Optional border for elements like the Google button
        if hasBorder {
            self.layer.borderWidth = 1
            self.layer.borderColor = UIColor.systemGray5.cgColor
        }
        
        // Layout height constraint
        NSLayoutConstraint.activate([
            self.heightAnchor.constraint(equalToConstant: 56)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
