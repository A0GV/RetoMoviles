//
//  TextContrasena.swift
//  operadores
//
//  Created by Monica Guzman on 12/10/25.
//

import SwiftUI

struct TextContrasena: View {
    @State public var gray3 = Color (red: 138/255, green: 138/255, blue: 142/255)
    @State public var gray2 = Color (red: 153/255, green: 153/255, blue: 153/255)
    @State public var gray1 = Color (red: 153/255, green: 153/255, blue: 153/255)
    
    @Binding public var contrasena:String // Linked to frontend
    @State private var isEditing: Bool = false // Change text color
    @State private var editedEmail: Bool = false // See if i can get text to stay black
    
    var body: some View {
        HStack {
            VStack (alignment: .leading) {
                // Contains label and text field
                Text("Contraseña")
                  .font(Font.custom("Open Sans", size: 13))
                  .foregroundColor(gray3)
                  .frame(width: 88, alignment: .topLeading)
                
                // To have the Hstack w password y el icon del ojo
                HStack {
                    /*
                    //SecureField but can't have an editing
                    TextField("Introduce tu contraseña", text: $contrasena, onEditingChanged: { editing in
                        self.isEditing = editing
                        self.editedEmail = true})
                    // Font stylings
                    .font(Font.custom("Open Sans", size: 13))
                    .foregroundColor(isEditing ? .black : gray2) // Keep correct colors
                    .frame(width: 282)
                    // More comfort typing
                    .textInputAutocapitalization(.never)
                    .disableAutocorrection(true)
                     */
                    SecureField("Introduce tu contraseña", text: $contrasena)
                    // Font stylings
                    .font(Font.custom("Open Sans", size: 13))
                    .foregroundColor(isEditing ? .black : gray2) // Keep correct colors
                    .frame(width: 282)
                    // More comfort typing
                    .textInputAutocapitalization(.never)
                    .disableAutocorrection(true)
                    
                    
                    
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
    TextContrasena(contrasena: .constant("weewoo!"))
}
