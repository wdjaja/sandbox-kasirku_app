part of '../cart.dart';

class _ItemCartSection extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final idr = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );

    return Consumer<CartProvider>(
      builder: (context, cart, build) {
        return ListView.separated(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final product = cart.item[index];
            return Row(
              spacing: 12,
              children: [
                Container(
                  width: 45,
                  height: 45,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AppColor.medGround.withValues(alpha: .3),
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(product.image, fit: BoxFit.cover),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 2,
                    children: [
                      RegularText.semiBold(product.name),
                      RegularText(
                        text: (idr.format(product.price * product.quantity)),
                      ),
                    ],
                  ),
                ),
                InkWell(
                  onTap: () {
                    cart.removeFromCart(product.id);
                  },
                  child: Icon(LucideIcons.squareMinus, color: AppColor.codeRed),
                ),
                RegularText.semiBold('${product.quantity}'),
                InkWell(
                  onTap: () {
                    cart.incrementProduct(product.id);
                  },
                  child: Icon(LucideIcons.squarePlus, color: AppColor.primary),
                ),
              ],
            );
          },
          separatorBuilder: (context, index) {
            return SizedBox(height: 12);
          },
          itemCount: cart.item.length,
        );
      },
    );
  }
}
