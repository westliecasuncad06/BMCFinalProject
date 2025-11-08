import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'peso_text.dart';
import '../main.dart';

/// Modern coffee-themed product card
class ProductCard extends StatelessWidget {
  final String productName;
  final double price;
  final String imageUrl;
  final VoidCallback onTap;
  final bool available;

  const ProductCard({
    super.key,
    required this.productName,
    required this.price,
    required this.imageUrl,
    required this.onTap,
    this.available = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: available ? onTap : null,
      child: Container(
        decoration: BoxDecoration(
          color: kFoam,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: kEspresso.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Product image with coffee bean overlay
            Expanded(
              flex: 3,
              child: Stack(
                children: [
                  // Image
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                    child: Image.network(
                      imageUrl,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          color: kCream,
                          child: Center(
                            child: CircularProgressIndicator(
                              color: kCoffeeBean,
                              strokeWidth: 2,
                            ),
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: kCream,
                          child: Center(
                            child: Icon(
                              Icons.coffee_outlined,
                              size: 48,
                              color: kLatte,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  // Gradient overlay for better text readability + unavailable badge
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 60,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            kEspresso.withOpacity(0.3),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (!available)
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.55),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'Unavailable',
                          style: GoogleFonts.poppins(
                            color: kFoam,
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Product details
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Product name
                    Text(
                      productName,
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        color: kEspresso,
                        height: 1.2,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const SizedBox(height: 4),

                    // Price and add button row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Price
                        available
                            ? PesoText(
                                amount: price,
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  color: kCoffeeBean,
                                  fontWeight: FontWeight.w700,
                                ),
                              )
                            : Text(
                                '—',
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  color: kLatte,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),

                        // Add to cart icon button
                        if (available)
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: kCaramel,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.add,
                              color: kFoam,
                              size: 18,
                            ),
                          )
                        else
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                            decoration: BoxDecoration(
                              color: kLatte,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.block,
                              color: kFoam,
                              size: 18,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
