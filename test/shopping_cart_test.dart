// test/shopping_cart_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_3/shopping_cart.dart'; // <--- Ajusta esta importación

void main() {
  late ShoppingCart cart;
  
  // setUp se ejecuta antes de cada prueba para asegurar que el carrito esté vacío
  setUp(() {
    cart = ShoppingCart();
  });
  
  group('ShoppingCart Logic and Discount (10% over 100)', () {

    test('should start with an empty cart, subtotal 0.0, and item count 0', () {
      // Assert
      expect(cart.items.length, 0);
      expect(cart.getItemCount(), 0); // Verifica el conteo
      expect(cart.getSubtotal(), 0.0);
    });

    test('should correctly add items and calculate subtotal and item count', () {
      // Act
      cart.addItem(50.0);
      cart.addItem(25.0);
      
      // Assert
      expect(cart.getSubtotal(), 75.0);
      expect(cart.getItemCount(), 2); // Verifica el conteo: 2 artículos
    });
    
    test('should ignore non-positive prices when adding items', () {
      // Act
      cart.addItem(10.0);
      cart.addItem(-5.0); // Debería ser ignorado
      cart.addItem(0.0);  // Debería ser ignorado
      cart.addItem(15.0);

      // Assert
      expect(cart.getItemCount(), 2);
      expect(cart.getSubtotal(), 25.0);
    });

    // Caso 1: Se aplica descuento (Subtotal > 100)
    test('should apply 10% discount when subtotal is over 100', () {
      // Arrange
      cart.addItem(60.0); 
      cart.addItem(60.0); // Subtotal = 120.0
      
      // Act
      final discount = cart.calculateDiscount();
      final total = cart.calculateFinalTotal();
      
      // Assert: Descuento: 12.0; Total: 108.0
      expect(discount, closeTo(12.0, 0.001));
      expect(total, closeTo(108.0, 0.001));
    });

    // Caso 2: No se aplica descuento (Subtotal <= 100)
    test('should not apply discount when subtotal is 100 or less', () {
      // Arrange
      cart.addItem(50.0);
      cart.addItem(50.0); // Subtotal = 100.0
      
      // Act
      final discount = cart.calculateDiscount();
      final total = cart.calculateFinalTotal();
      
      // Assert: Descuento: 0.0; Total: 100.0
      expect(discount, 0.0);
      expect(total, 100.0);
    });
    
  });
}