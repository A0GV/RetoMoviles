//
//  textCorreo.swift
//  operadores
//
//  Created by Monica Guzman on 12/10/25.
//

import SwiftUI

struct textCorreo: View {
    @State public var gray2 = Color (red: 153/255, green: 153/255, blue: 153/255)
    @State public var gray1 = Color (red: 153/255, green: 153/255, blue: 153/255)
    
    @State public var email:String = ""
    
    var body: some View {
        HStack {
            VStack (alignment: .leading) {
                // Contains label and text field
                Text("Correo")
                  .font(Font.custom("Open Sans", size: 13))
                  .foregroundColor(gray2)
                  .frame(width: 88, alignment: .topLeading)
                
                TextField("Introduce tu correo", text: $email)
                {}
                    .font(Font.custom("Open Sans", size: 13))
                    .foregroundColor(gray1)
                    .frame(width: 282)
            }
        }
        .padding(.leading, 16)
        .padding([.top, .bottom], 5)
        .background(.white)
        .cornerRadius(10)
        .frame(width: 298)
    }
}

#Preview {
    textCorreo()
}
