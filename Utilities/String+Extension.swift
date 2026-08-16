//
//  String+Extension.swift
//  MBITracker
//
//  String validation helpers
//
//  Created by Jogender Singh on 15/08/26.
//

import Foundation

extension String {
    
    // MARK: - Email Validation
    
    var isValidEmail: Bool {
        let emailRegex = #"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,64}$"#
        
        return NSPredicate(
            format: "SELF MATCHES %@",
            emailRegex
        ).evaluate(with: self)
    }
    
    
    // MARK: - Trim Whitespace
    
    var trimmed: String {
        trimmingCharacters(
            in: .whitespacesAndNewlines
        )
    }
}
