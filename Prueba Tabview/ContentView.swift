//
//  ContentView.swift
//  Prueba Tabview
//
//  Created by Equipo 2 on 18/3/26.
//

import SwiftUI

struct ContentView: View {

    init() {
        // Configuramos el componente nativo para asegurar 100% la transparencia en cualquier situación
        let appearance = UITabBarAppearance()
        appearance.configureWithTransparentBackground() // Vuelve el fondo de la barra transparente
        
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
        
        // Color de iconos no seleccionados (opcional)
        UITabBar.appearance().unselectedItemTintColor = UIColor.white.withAlphaComponent(0.6)
    }
    
    var body: some View {
        TabView {
            // --- PESTAÑA 1 ---
            ContenedorConFondo {
                ScrollView {
                    VStack {
                        Text("Pantalla de Inicio")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                    }
                }
            }
            .tabItem {
                Label("Inicio", systemImage: "house.fill")
            }
            .toolbarBackground(.hidden, for: .tabBar) // Fuerza la ocultación en SwiftUI
            
            // --- PESTAÑA 2 ---
            ContenedorConFondo {
                VStack {
                    Text("Ajustes")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }
            }
            .tabItem {
                Label("Ajustes", systemImage: "gearshape.fill")
            }
            .toolbarBackground(.hidden, for: .tabBar)
        }
        .tint(.white) // Color del icono seleccionado
    }
    
}

struct ContenedorConFondo<Content: View>: View {
    let content: Content
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    var body: some View {
        ZStack {
            // Este es tu fondo que se verá a través de la Tab Bar
            LinearGradient(
                gradient: Gradient(colors: [.indigo, .purple, .black]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea() // IMPORTANTE: Esto empuja el fondo por debajo de la Tab Bar
            
            // Aquí va el contenido de tu vista (ej. listas, textos)
            content
        }
    }
}


#Preview {
    ContentView()
}
