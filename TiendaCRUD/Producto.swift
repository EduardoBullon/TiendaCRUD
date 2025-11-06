//
//  Producto.swift
//  TiendaCRUD
//
//  Created by Eduardo Fernando Bullon Vera  on 6/11/25.
//

import Foundation
import SwiftData

@Model
class Producto {
    // Usamos UUID para un ID único autogenerado
    var idProducto: UUID
    var nombre: String
    var precio: Double  // Usamos Double para precios
    var stock: Int      // Usamos Int para el stock
    var categoria: String
    
  
    @Attribute(.externalStorage)
    var imagen: Data?
    
    
    init(nombre: String, precio: Double, stock: Int, categoria: String, imagen: Data? = nil) {
        self.idProducto = UUID() 
        self.nombre = nombre
        self.precio = precio
        self.stock = stock
        self.categoria = categoria
        self.imagen = imagen
    }
}
