import 'package:kasirku_app/providers/cart_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:kasirku_app/colors.dart';
import 'package:kasirku_app/components/components.dart';
import 'package:kasirku_app/models/product_model.dart';
import 'package:kasirku_app/pages/cart.dart';
import 'package:kasirku_app/pages/product.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

class CatalogPage extends StatefulWidget {
  const new({super.key});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  final searchController = TextEditingController();

  final List<ProductModel> products = [
    ProductModel(
      id: 'BEV-001',
      name: 'Espresso',
      price: 15000,
      image: 'https://ui-avatars.com/api/?name=Kopi+Espresso&background=3d2923&color=fff',
    ),

    ProductModel(
      id: 'BEV-002',
      name: 'Americano',
      price: 20000,
      image: 'https://ui-avatars.com/api/?name=Kopi+Americano&background=2C2221&color=fff',
    ),

    ProductModel(
      id: 'BEV-003',
      name: 'Cappucino',
      price: 30000,
      image: 'https://ui-avatars.com/api/?name=Kopi+Cappucino&background=a56734&color=fff',
    ),

    ProductModel(
      id: 'BEV-004',
      name: 'Latte',
      price: 35000,
      image: 'https://ui-avatars.com/api/?name=Kopi+Latte&background=f1daae&color=3d2923',
    ),

    ProductModel(
      id: 'BEV-005',
      name: 'Tiramisu Latte',
      price: 35000,
      image: 'https://ui-avatars.com/api/?name=Tiramisu+Latte&background=a05135&color=fff',
    ),

    ProductModel(
      id: 'BEV-006',
      name: 'Matcha Drink',
      price: 30000,
      image: 'https://ui-avatars.com/api/?name=Matcha+Drikns&background=8aa739&color=331915',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog data'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ProductPage()),
                );
              },
              icon: Icon(LucideIcons.box),
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: RegularFormInput(
              controller: searchController,
              hintText: 'Cari Nama data Atau SKU',
              icon: const Icon(LucideIcons.search, size: 22),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 100),
              itemCount: products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 3 / 4,
              ),
              itemBuilder: (context, index) {
                final product = products[index];
                return CardProduct(
                  data: product,
                  quantity: cart.productQuantity(product.id),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: cart.item.isEmpty
          ? null
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CartPage()),
                    );
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 24, vertical: 1),
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColor.primary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      spacing: 16,
                      children: [
                        Icon(
                          LucideIcons.shoppingCart,
                          color: AppColor.superWhite,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RegularText.semiBold(
                                '${cart.item.length} items',
                                color: AppColor.superWhite,
                              ),
                              RegularText.semiBold(
                                NumberFormat.currency(
                                  locale: 'id',
                                  symbol: 'Rp ',
                                ).format(cart.totalPrice),
                                color: AppColor.superWhite,
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          LucideIcons.squareChevronRight,
                          color: AppColor.superWhite,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
