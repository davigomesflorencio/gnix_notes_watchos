//
//  CreditsView.swift
//  gnix_notes Watch App
//
//  Created by Davi Gomes Florencio on 07/02/26.
//

import SwiftUI

struct CreditsView: View {
  
  @State private var randomNumber: Int = Int.random(in: 1..<4)
  
  private var randomImage: String {
    return "developer-no\(randomNumber)"
  }
  
  var body: some View {
    VStack(spacing: 3){
      Image(randomImage)
        .resizable()
        .scaledToFit()
        .layoutPriority(1)
      
      
      HeaderView(title: "Credits")
      
      Text("Davi Gomes Florencio")
        .foregroundColor(.primary)
        .fontWeight(.bold)
      
      Text("Developer Mobile")
        .font(.footnote)
        .foregroundColor(.secondary)
        .fontWeight(.light)
    }
  }
}

#Preview {
  CreditsView()
}
