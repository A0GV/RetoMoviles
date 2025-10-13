//
//  blueTitle.swift
//  operadores
//
//  Created by Monica Guzman on 12/10/25.
//

import SwiftUI

struct blueTitle: View {
    @State public var title = "Title" // Title passed
    @State public var marineBlue:Color// = Color (red: 1/255, green: 104/255, blue: 138/255)
    
    var body: some View {
        VStack {
            Text(title)
                .font(Font.custom("Open Sans", size: 25)
                    .weight(.bold))
                .multilineTextAlignment(.center)
                .foregroundStyle(marineBlue)

        }
    }
}

#Preview {
    blueTitle(title: "Title", marineBlue: Color(red: 1/255, green: 1/255, blue: 1/255)) // Default vars
}
