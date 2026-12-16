import 'package:kasirku_app/extension/currency_extention.dart';
import 'package:kasirku_app/providers/cart_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:kasirku_app/colors.dart';
import 'package:intl/intl.dart';
import 'package:kasirku_app/components/components.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

part 'sections/bottom_sheet_discount_section.dart';
part 'sections/bottom_sheet_payment_section.dart';
part 'sections/item_cart_section.dart';

class CartPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(title: Text('Keranjang')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 12,
              children: [
                SubtitleText(text: 'Pesanan'),
                InkWell(
                  child: SubtitleText(
                    text: '+ Diskon',
                    color: AppColor.primary,
                  ),
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (context) {
                        return _BottomSheetDiscountSection();
                      },
                    );
                  },
                ),
              ],
            ),
            Divider(),
            _ItemCartSection(),
            Divider(),
            SubtitleText(text: 'Detail Transaksi'),
            Divider(),
            Column(
              spacing: 8,
              children: [
                _buildTitle(
                  title: 'Jumlah pesanan',
                  value: '${cart.totalQuantity}',
                ),
                _buildTitle(title: 'Subtotal', value: cart.subPrice.currency),
                _buildTitle(title: 'Pajak', value: cart.pajak.currency),
                _buildTitle(title: 'Diskon', value: '0'),
              ],
            ),
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 12,
              children: [
                RegularText.semiBold('Estimasi Tagihan'),
                RegularText.semiBold(cart.totalPrice.currency),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            spacing: 12,
            children: [
              Row(
                spacing: 12,
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      child: Text('Batalkan'),
                    ),
                  ),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      child: Text('Draft'),
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    builder: (context) {
                      return _BottomSheetPaymentSection();
                    },
                  );
                },
                child: Text('Lanjutkan'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTitle({required String title, required String value}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 12,
      children: [
        RegularText(text: title),
        RegularText.semiBold(value),
      ],
    );
  }
}
