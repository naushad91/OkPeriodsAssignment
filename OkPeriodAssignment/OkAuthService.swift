//
//  OkAuthService.swift
//  OkPeriodAssignment
//
//  Created by Naushad Ali Khan on 25/05/26.
//

import UIKit
import FirebaseAuth
import GoogleSignIn

final class OKAuthService {
    
    static let shared = OKAuthService()
    private init() {}
    
    func signInWithGoogle(presentingViewController: UIViewController, completion: @escaping (Result<AuthDataResult, Error>) -> Void) {
        // 1. Trigger the Google Sign-In SDK client popup window
        GIDSignIn.sharedInstance.signIn(withPresenting: presentingViewController) { signInResult, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let user = signInResult?.user,
                  let idToken = user.idToken?.tokenString else {
                let tokenError = NSError(domain: "AuthService", code: -1, userInfo: [NSLocalizedDescriptionKey: "Failed to retrieve Google ID Token."])
                completion(.failure(tokenError))
                return
            }
            
            // 2. Extract the authentication credentials needed for Firebase authentication
            let accessToken = user.accessToken.tokenString
            let credential = GoogleAuthProvider.credential(withIDToken: idToken, accessToken: accessToken)
            
            // 3. Authenticate directly with your Firebase service node
            Auth.auth().signIn(with: credential) { authResult, firebaseError in
                if let firebaseError = firebaseError {
                    completion(.failure(firebaseError))
                    return
                }
                
                if let authResult = authResult {
                    completion(.success(authResult))
                }
            }
        }
    }
}
