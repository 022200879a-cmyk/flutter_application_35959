// lib/shopping_cart.dart

class ShoppingCart {
  // Almacena los precios de los artículos
  final List<double> items = []; 
  
  /// Añade un precio (artículo) al carrito si es positivo.
  void addItem(double price) {
    if (price > 0) {
      items.add(price);
    }
  }

  /// Devuelve la cantidad de artículos actualmente en el carrito.
  int getItemCount() {
    return items.length;
  }
  
  /// Calcula la suma de todos los precios (Subtotal).
  double getSubtotal() {
    if (items.isEmpty) {
      return 0.0;
    }
    // Usa reduce para sumar todos los elementos de la lista
    return items.reduce((a, b) => a + b);
  }

  /// Aplica 10% de descuento si el subtotal supera 100.0.
  double calculateDiscount() {
    double subtotal = getSubtotal();
    
    // Si el subtotal es mayor a 100.0, se aplica el 10%
    if (subtotal > 100.0) {
      return subtotal * 0.10; 
    }
    return 0.0;
  }

  /// Calcula el total final: Subtotal - Descuento.
  double calculateFinalTotal() {
    double subtotal = getSubtotal();
    double discount = calculateDiscount();
    return subtotal - discount;
  }
}