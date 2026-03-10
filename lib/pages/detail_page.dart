import 'package:flutter/material.dart';

class DetailPage extends StatefulWidget {
  final dynamic product;

  const DetailPage({super.key, required this.product});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {

  void toggleFavorite() {
    setState(() {
      widget.product.isFavorite = !widget.product.isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product.name),
        actions: [
          IconButton(
            icon: Icon(
              Icons.favorite,
              color: widget.product.isFavorite ? Colors.red : Colors.grey,
            ),
            onPressed: toggleFavorite,
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // FOTO PRODUK
            Image.network(
              widget.product.image,
              width: double.infinity,
              height: 400,
              fit: BoxFit.cover,
            ),

            const SizedBox(height: 20),

            Text(
              widget.product.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text("Harga: Rp ${widget.product.price}"),
            Text("Rating: ⭐ ${widget.product.rating}"),

            const SizedBox(height: 15),

            Text(widget.product.description),
          ],
        ),
      ),
    );
  }
}