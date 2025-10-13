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
    
    
    var body: some View {
        VStack (alignment: .center) {
            // LOGO DE NOVA
            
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
            
            // Contraseña
            TextContrasena()
            
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity) // No colorea otherwise ver si se puede arreglar
        .background(backgroundColor.ignoresSafeArea())
        
    }
}

#Preview {
    ContentView()
}
