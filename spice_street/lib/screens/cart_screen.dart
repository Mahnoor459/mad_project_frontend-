import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/food_provider.dart';

class CartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cartData = Provider.of<FoodProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Cart"), 
        backgroundColor: Colors.orange, 
        foregroundColor: Colors.white,
      ),
      body: cartData.cart.isEmpty 
      ? const Center(child: Text("Your cart is empty!", style: TextStyle(fontSize: 18)))
      : Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: cartData.cart.length,
                itemBuilder: (ctx, i) {
                  final item = cartData.cart[i];
                  return Card(
                    margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                    elevation: 2,
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          item['product'].image, 
                          width: 50, 
                          height: 50, 
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => const Icon(Icons.fastfood),
                        ),
                      ),
                      title: Text(item['product'].name, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text("${item['quantity']} x Rs. ${item['product'].price}"),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "Rs. ${item['quantity'] * item['product'].price}", 
                            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.orange)
                          ),
                          const SizedBox(width: 10),
                          IconButton(
                            icon: const Icon(Icons.delete_outline, color: Colors.red),
                            onPressed: () {
                              // This calls the function in your Provider to remove the item
                              cartData.removeFromCart(i); 
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Item removed from cart"), duration: Duration(seconds: 1)),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            
            // Total Payable Section
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white, 
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)]
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Total Payable:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(
                    "Rs. ${cartData.totalAmount}", 
                    style: const TextStyle(fontSize: 22, color: Colors.orange, fontWeight: FontWeight.bold)
                  ),
                ],
              ),
            ),
            
            // Checkout Button
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    // Placeholder for checkout logic
                  }, 
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
                  ), 
                  child: const Text(
                    "Proceed to Checkout", 
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)
                  )
                ),
              ),
            )
          ],
        ),
    );
  }
}