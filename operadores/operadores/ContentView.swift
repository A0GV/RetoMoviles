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
    
    // Login
    func iniciarSesion() {
        print("Inició sesión")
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
            textCorreo()
                .padding(.bottom, 10)
            
            // Contraseña
            TextContrasena()
            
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
            //.frame(width: 113, alignment: .top)
            
        }
            
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity) // No colorea otherwise ver si se puede arreglar
        .background(backgroundColor.ignoresSafeArea())
        
    }
}

#Preview {
    ContentView()
}
