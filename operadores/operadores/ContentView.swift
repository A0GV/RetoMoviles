//
//  ContentView.swift
//  operadores
//
//  Created by Monica Guzman on 12/10/25.
//

import SwiftUI

struct ContentView: View {
    // Colors for full app
    @State public var backgroundColor = Color (red: 242/255, green: 242/255, blue: 242/255)
    // Oranges
    @State public var novaLogoOrange = Color (red: 248/255, green: 179/255, blue: 48/255)
    @State public var orange = Color (red: 255/255, green: 153/255, blue: 0/255)
    // Blue
    @State public var marineBlue = Color (red: 1/255, green: 104/255, blue: 138/255)
    // White
    @State public var white = Color (red: 255/255, green: 255/255, blue: 255/255)
    // Gray, order lightest to heaviest
    @State public var gray1 = Color (red: 197/255, green: 197/255, blue: 199/255)
    @State public var gray2 = Color (red: 153/255, green: 153/255, blue: 153/255)
    @State public var gray3 = Color (red: 138/255, green: 138/255, blue: 142/255)
    
    // Vars, change to binding later on
    
    
    // Alets
    @State private var loginAlert: Bool = false // Alert to show errors and such
    @State private var loginErrorDesc: String = "No funcionó" // Have some sort of error, show it
    
    // Add valid/invalid people, maybe list of elements and checks if it exists? For now maybe hardcode to one person
    
    // Caputrar credeciales
    @State private var opEmail: String = ""
    @State private var opPassword: String = ""
    
    // Hardcoded useer approved CHECK CRISTINA if can have hardcoded, and hiding password as typing
    @State private var userEmail: String = "jaime_padilla@nova.com"
    @State private var userPass: String = "abc321"
    
    // Login button functionality
    func iniciarSesion() {
        print("Pulsó iniciar sesión")
        // Checar campos
        if (opEmail == "" && opPassword == "") {
            // No set email or password
            loginErrorDesc = "Favor de ingresar su correo y contraseña"
            loginAlert = true // Show the alert
        } else if (opEmail == "") {
            // Missing email
            loginErrorDesc = "Favor de ingresar su correo"
            loginAlert = true // Show the alert
        } else if (opPassword == "") {
            // Missing password
            loginErrorDesc = "Favor de ingresar su contraseña"
            loginAlert = true // Show the alert
        } else {
            // Valid components
            // Check if credentials are valid
            if (opEmail == userEmail && opPassword == userPass) {
                print("Succesfull inicio de sesión")
                loginAlert = false // Make sure it's false
            } else {
                loginErrorDesc = "Correo o contraseña incorrectos"
                loginAlert = true // Shows error
            }
        }
        
        // Missing password
            
            // Valid components
                // Check if credentials are valid
                    // Valid, redirect to home
                // Credentials invalid
                    // Error alert
        
            // Valid, redirect
        
    }
    
    
    var body: some View {
        VStack (alignment: .center) {
            // LOGO DE NOVA
            Image("novaLogo")
                .resizable(resizingMode: .stretch)
                .aspectRatio(contentMode: .fit)
                .frame(height: 55.07204818725586)
                .padding(.bottom, 32)
            
            // Títulos arriba de página
            Text("Iniciar sesión")
                .font(Font.custom("Open Sans", size: 25)
                    .weight(.bold))
                .multilineTextAlignment(.center)
                .foregroundStyle(orange)
                .padding(.bottom, 32)
            
            // Will be reused throughout page
            blueTitle(title: "Operadores", marineBlue: marineBlue)
                .padding(.bottom, 32)
            
            // Login
            textCorreo(email: $opEmail)
                .padding(.bottom, 10)
            
            // Contraseña
            TextContrasena(contrasena: $opPassword)
            
            // Sign in button
            Button(action: iniciarSesion) {
                Text("Iniciar sesión")
            }
            .font(
                Font.custom("Open Sans", size: 17)
                    .weight(.semibold)
            )
            .frame(width: 266, alignment: .top) // Since text fields are 298. and need interior pardding 16, just did 298 - 32
            .padding(16)
            .background(marineBlue)
            .tint(white)
            .cornerRadius(10)
            .padding(.vertical, 32) // Dist to other elems
            .padding(.bottom, 120) // Ver si mover para arriba o para abajo
            //.frame(width: 113, alignment: .top)
            
            // Alert, uses var to give the error and bool to see whether show error
            .alert(loginErrorDesc, isPresented: $loginAlert) {
                Button("Ok") {}
            }
            .tint(marineBlue)
            
            // TEMP
            //Text(opEmail) // temp disp
            //Text(opPassword) // temp disp
            
            
        }
            
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity) // No colorea otherwise ver si se puede arreglar
        .background(backgroundColor.ignoresSafeArea())
        
    }
}

#Preview {
    ContentView()
}
