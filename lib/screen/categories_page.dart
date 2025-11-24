import 'package:demo_sqlite/screen/add_category.dart';
import 'package:flutter/material.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  bool isIncome = true;

  // Dummy data dulu, nanti kamu hubungkan ke SQLite
  List<String> incomeCategories = ["Gaji Bulanan", "Freelance"];
  List<String> expenseCategories = ["Makan", "Transport"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Categories"),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Switch Income / Expense
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Switch(
                      value: isIncome,
                      onChanged: (val) {
                        setState(() => isIncome = val);
                      },
                      activeColor: Colors.green,
                    ),
                    Text(
                      isIncome ? "Income" : "Expense",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),

                /// Tombol tambah kategori
                IconButton(
                  onPressed: () async {
                    // NAVIGATE KE HALAMAN TAMBAH
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            AddCategoryPage(isIncome: isIncome),
                      ),
                    );
                  },
                  icon: const Icon(Icons.add),
                  iconSize: 28,
                )
              ],
            ),

            const SizedBox(height: 10),

            /// List kategori
            Expanded(
              child: ListView(
                children: (isIncome ? incomeCategories : expenseCategories)
                    .map((cat) => categoryTile(cat))
                    .toList(),
              ),
            )
          ],
        ),
      ),
    );
  }

  /// WIDGET TILE KATEGORI
  Widget categoryTile(String title) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: Icon(
          isIncome ? Icons.download : Icons.upload,
          color: isIncome ? Colors.green : Colors.red,
        ),
        title: Text(title),

        /// EDIT DAN DELETE
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
