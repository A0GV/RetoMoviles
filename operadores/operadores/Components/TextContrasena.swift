//
//  TextContrasena.swift
//  operadores
//
//  Created by Monica Guzman on 12/10/25.
//

import SwiftUI

struct TextContrasena: View {
    @State public var gray2 = Color (red: 153/255, green: 153/255, blue: 153/255)
    @State public var gray1 = Color (red: 153/255, green: 153/255, blue: 153/255)
    
    @State public var contrasena:String = ""
    
    var body: some View {
        HStack {
            VStack (alignment: .leading) {
                // Contains label and text field
                Text("Contraseña")
                  .font(Font.custom("Open Sans", size: 13))
                  .foregroundColor(gray2)
                  .frame(width: 88, alignment: .topLeading)
                
                // To have the Hstack w password y el icon del ojo
                HStack {
                    TextField("Introduce tu contraseña", text: $contrasena)
                    {}
                        .font(Font.custom("Open Sans", size: 13))
                        .foregroundColor(gray1)
                        .frame(width: 282)
                    
                    // Icono de ojo
                    /*
                    Button(action: {
                                // Action to perform when the button is tapped
                                print("Ojo tapped")
                            }) {
                                Label("My Button", systemImage: "star.fill") // Use systemImage for SF Symbols
                                    .font(.title) // Customize font size
                                    .foregroundColor(.blue) // Customize text and icon color
                            }
                     */
                }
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
    TextContrasena()
}
