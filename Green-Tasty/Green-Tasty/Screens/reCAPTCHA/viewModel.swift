//
//  viewModel.swift
//  Green-Tasty
//
//  Created by Mykyta Yarovoi on 11.05.2026.
//

import Foundation
import RecaptchaEnterprise

@MainActor
@Observable
class ViewModel {
  private var recaptchaClient: RecaptchaClient?

  init() {
     Task {
      do {
        self.recaptchaClient = try await Recaptcha.fetchClient(withSiteKey: "6Ld6TeQsAAAAALPBr8ZTlTlQK2FfhpjyDciAqKPc")
      } catch let error as RecaptchaError {
         print("RecaptchaClient creation error: \(String(describing: error.errorMessage)).")
      }
    }
  }
    
    func execute() {
      guard let recaptchaClient = self.recaptchaClient else {
        print("Client not initialized correctly.")
        return
      }

      Task {
        do {
          let token = try await recaptchaClient.execute(withAction: RecaptchaAction.login)
          print(token)
        } catch let error as RecaptchaError {
          print(error.errorMessage)
        }
      }
    }
}
