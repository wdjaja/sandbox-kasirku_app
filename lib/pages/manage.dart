import 'package:material_ui/material_ui.dart';
import 'package:kasirku_app/components/components.dart';

class ManagePage extends StatefulWidget {
  const new({super.key, this.data});

  final String? data;

  @override
  State<ManagePage> createState() => _ManagePageState();
}

class _ManagePageState extends State<ManagePage> {
  final nameController = TextEditingController();
  final descController = TextEditingController();
  final priceController = TextEditingController();
  final unitController = TextEditingController();
  final discountController = TextEditingController();
  final skuController = TextEditingController();
  final stockController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    if (widget.data != null) {
      setState(() {
        nameController.text = widget.data ?? '';
      });
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    descController.dispose();
    priceController.dispose();
    unitController.dispose();
    discountController.dispose();
    skuController.dispose();
    stockController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.data != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit data' : 'Tambah data')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Column(
          spacing: 12,
          children: [
            RegularFormInput(
              label: 'Nama data',
              controller: nameController,
              hintText: 'Masukkan Nama data',
            ),
            RegularFormInput(
              label: 'Deskripsi',
              controller: descController,
              hintText: 'Masukkan Deskripsi data',
              minLines: 2,
              maxLines: 4,
              maxLength: 200,
            ),
            Row(
              spacing: 12,
              children: [
                Expanded(
                  child: RegularFormInput(
                    label: 'Harga Regular',
                    controller: priceController,
                    hintText: 'Rp 0',
                    keyboardType: TextInputType.number,
                  ),
                ),
                Expanded(
                  child: RegularFormInput(
                    label: 'Unit',
                    controller: unitController,
                    hintText: 'Pcs',
                  ),
                ),
              ],
            ),
            RegularFormInput(
              label: 'Harga Diskon',
              controller: discountController,
              hintText: 'Rp 0',
              keyboardType: TextInputType.number,
            ),
            RegularFormInput(
              label: 'SKU (Stock Keeping Unit)',
              controller: skuController,
              hintText: 'SKU (Stock Keeping Unit)',
            ),
            RegularFormInput(
              label: 'Total Stock',
              controller: stockController,
              hintText: '0',
              keyboardType: TextInputType.number,
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ElevatedButton(onPressed: () {}, child: Text('Simpan')),
        ),
      ),
    );
  }
}
