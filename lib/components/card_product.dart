import 'package:material_ui/material_ui.dart';
import 'package:kasirku_app/extension/currency_extention.dart';
import 'package:kasirku_app/models/product_model.dart';
import 'package:kasirku_app/pages/manage.dart';
import 'package:kasirku_app/components/components.dart';
import 'package:kasirku_app/colors.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:kasirku_app/providers/cart_provider.dart';
import 'package:provider/provider.dart';

class CardProduct extends StatelessWidget {
  const new({
    super.key,
    this.isProductPage = false,
    required this.data,
    this.quantity = 1,
  });

  final bool isProductPage;
  final ProductModel data;
  final double quantity;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: AppColor.medGround),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(
                  color: AppColor.medGround.withValues(alpha: .3),
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(data.image, fit: BoxFit.cover),
              ),
            ),
          ),
          SizedBox(height: 4),
          RegularText(
            text: data.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.start,
          ),
          SizedBox(height: 2),
          // ignore: unnecessary_string_interpolations
          SubtitleText(text: data.price.currency),
          SizedBox(height: 8),
          isProductPage
              ? SizedBox(
                  height: 32,
                  child: Row(
                    spacing: 12,
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(8),
                            ),
                            backgroundColor: AppColor.codeRed,
                          ),
                          child: Text('Hapus', style: TextStyle(fontSize: 12)),
                        ),
                      ),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return ManagePage(data: 'Kopi Espresso');
                                },
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(8),
                            ),
                          ),
                          child: Text('Edit', style: TextStyle(fontSize: 12)),
                        ),
                      ),
                    ],
                  ),
                )
              : quantity > 0
              ? Container(
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColor.primaryShade.withValues(alpha: .3),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          minimumSize: Size(32, 36),
                          padding: EdgeInsets.all(6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                          context.read<CartProvider>().removeFromCart(data);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                '${data.quantity} ${data.name} dikurangi dari Keranjang',
                              ),
                            ),
                          );
                        },
                        child: Icon(LucideIcons.minus),
                      ),
                      Expanded(
                        child: Text('$quantity', textAlign: TextAlign.center),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(32, 36),
                          padding: EdgeInsets.all(6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                          context.read<CartProvider>().addToCart(data);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                '${data.quantity} ${data.name} ditambahkan kedalam Keranjang',
                              ),
                            ),
                          );
                        },
                        child: Icon(LucideIcons.plus),
                      ),
                    ],
                  ),
                )
              : SizedBox(
                  height: 32,
                  child: ElevatedButton(
                    onPressed: () {
                      context.read<CartProvider>().addToCart(data);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '${data.quantity} ${data.name} ditambahkan kedalam Keranjang',
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(8),
                      ),
                    ),
                    child: Text('Tambah', style: TextStyle(fontSize: 12)),
                  ),
                ),
        ],
      ),
    );
  }
}
