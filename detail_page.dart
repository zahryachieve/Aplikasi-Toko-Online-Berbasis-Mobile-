
import 'package:flutter/material.dart';
import 'model/product.dart';

class DetailPage extends StatefulWidget {
  final Product product;

  DetailPage({required this.product});

  @override
  _DetailPageState createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      backgroundColor: Color(0xFFF5F7FA),

      appBar: AppBar(
        title: Text(product.name),
        backgroundColor: Colors.indigo,
        elevation: 0,
      ),

      body: Column(
        children: [
          // 🔥 HERO IMAGE / ICON
          Hero(
            tag: product.name,
            child: Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.indigo.withOpacity(0.1),
              ),
              child: Icon(
                Icons.shopping_bag,
                size: 100,
                color: Colors.indigo,
              ),
            ),
          ),

          Expanded(
            child: Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(25),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // NAMA PRODUK
                  Text(
                    product.name,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  // HARGA
                  Text(
                    "Rp ${product.price}",
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.indigo,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 15),

                  // DESKRIPSI
                  Text(
                    product.description,
                    style: TextStyle(color: Colors.grey[700]),
                  ),

                  SizedBox(height: 20),

                  // 🔢 QUANTITY SELECTOR
                  Row(
                    children: [
                      Text("Jumlah:",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(width: 10),

                      IconButton(
                        onPressed: () {
                          if (quantity > 1) {
                            setState(() => quantity--);
                          }
                        },
                        icon: Icon(Icons.remove_circle_outline),
                      ),

                      AnimatedSwitcher(
                        duration: Duration(milliseconds: 300),
                        child: Text(
                          "$quantity",
                          key: ValueKey(quantity),
                          style: TextStyle(fontSize: 18),
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          setState(() => quantity++);
                        },
                        icon: Icon(Icons.add_circle_outline),
                      ),
                    ],
                  ),

                  Spacer(),

                  // 🛒 BUTTON TAMBAH KE KERANJANG
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        padding: EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                                "${product.name} ditambahkan ke keranjang ($quantity)"),
                          ),
                        );
                      },
                      icon: Icon(Icons.shopping_cart),
                      label: Text(
                        "Tambah ke Keranjang",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}