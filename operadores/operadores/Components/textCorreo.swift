//
//  textCorreo.swift
//  operadores
//
//  Created by Monica Guzman on 12/10/25.
//

import SwiftUI

struct textCorreo: View {
    @State public var gray3 = Color (red: 138/255, green: 138/255, blue: 142/255)
    @State public var gray2 = Color (red: 153/255, green: 153/255, blue: 153/255)
    @State public var gray1 = Color (red: 153/255, green: 153/255, blue: 153/255)
    
    @Binding public var email:String // Bind to frontend
    @State private var isEditing: Bool = false // Change text color
    @State private var editedEmail: Bool = false // See if i can get text to stay black
    
    var body: some View {
        HStack {
            VStack (alignment: .leading) {
                // Contains label and text field
                Text("Correo")
                  .font(Font.custom("Open Sans", size: 13))
                  .foregroundColor(gray3)
                  .frame(width: 88, alignment: .topLeading)
                
                TextField("Introduce tu correo", text: $email, onEditingChanged: { editing in
                    self.isEditing = editing
                    self.editedEmail = true})
                    .font(Font.custom("Open Sans", size: 13))
                    //.foregroundColor(gray2)
                    .foregroundColor(isEditing ? .black : gray2) // Change color based on editing state
                    //.foregroundColor(editedEmail ? .black : ) // Change color based on editing state
                    .frame(width: 282)
                    // More comfort typing
                    .textInputAutocapitalization(.never)
                    .disableAutocorrection(true)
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
    textCorreo(email: .constant("operador@nova.com"))
}
