
import 'package:flutter/material.dart';
import 'package:mobilna_parfimerija/data/perfume_data.dart';
import 'package:mobilna_parfimerija/models/perfume.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  late List<Perfume> perfumes;

  
  final List<Map<String, dynamic>> users = [
    {
      'name': 'Marko Markovic',
      'email': 'marko@gmail.com',
      'isAdmin': false,
    },
    {
      'name': 'Ana Anic',
      'email': 'ana@gmail.com',
      'isAdmin': false,
    },
    {
      'name': 'Admin',
      'email': 'admin@scenthouse.com',
      'isAdmin': true,
    },
  ];

  @override
  void initState() {
    super.initState();
    perfumes = List<Perfume>.from(PerfumeData.all);
  }

  
  void deletePerfume(int index) {
    setState(() {
      perfumes.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Parfem je obrisan.'),
      ),
    );
  }

  
  void deleteUser(int index) {
    if (users[index]['isAdmin'] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Administratorski nalog ne može biti obrisan.'),
        ),
      );
      return;
    }

    setState(() {
      users.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Korisnik je obrisan.'),
      ),
    );
  }

  
  Future<void> showPerfumeDialog({Perfume? perfume, int? index}) async {
    final nameController =
        TextEditingController(text: perfume?.name ?? '');

    final brandController =
        TextEditingController(text: perfume?.brand ?? '');

    final priceController =
        TextEditingController(
          text: perfume?.basePrice.toString() ?? '',
        );

    final descriptionController =
        TextEditingController(text: perfume?.description ?? '');

    PerfumeCategory selectedCategory =
        perfume?.category ?? PerfumeCategory.unisex;

    String selectedFamily =
        perfume?.family ?? PerfumeData.families.first;

    final result = await showDialog<Perfume>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(
                perfume == null
                    ? 'Dodavanje parfema'
                    : 'Izmena parfema',
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'Naziv parfema',
                      ),
                    ),
                    TextField(
                      controller: brandController,
                      decoration: const InputDecoration(
                        labelText: 'Brend',
                      ),
                    ),
                    TextField(
                      controller: priceController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Cena (RSD)',
                      ),
                    ),
                    TextField(
                      controller: descriptionController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Opis parfema',
                      ),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<PerfumeCategory>(
                      value: selectedCategory,
                      decoration: const InputDecoration(
                        labelText: 'Kategorija',
                      ),
                      items: PerfumeCategory.values.map((category) {
                        return DropdownMenuItem(
                          value: category,
                          child: Text(category.label),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setDialogState(() {
                            selectedCategory = value;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      value: selectedFamily,
                      decoration: const InputDecoration(
                        labelText: 'Mirisna porodica',
                      ),
                      items: PerfumeData.families.map((family) {
                        return DropdownMenuItem(
                          value: family,
                          child: Text(family),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setDialogState(() {
                            selectedFamily = value;
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Odustani'),
                ),
                ElevatedButton(
                  onPressed: () {
                    final price =
                        int.tryParse(priceController.text);

                    if (nameController.text.trim().isEmpty ||
                        brandController.text.trim().isEmpty ||
                        price == null ||
                        price <= 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Unesi naziv, brend i ispravnu cenu.',
                          ),
                        ),
                      );
                      return;
                    }

                    final editedPerfume = Perfume(
                      id: perfume?.id ??
                          DateTime.now()
                              .millisecondsSinceEpoch
                              .toString(),
                      name: nameController.text.trim(),
                      brand: brandController.text.trim(),
                      category: selectedCategory,
                      family: selectedFamily,
                      basePrice: price,
                      rating: perfume?.rating ?? 0.0,
                      shape: perfume?.shape ?? 0,
                      liquid: perfume?.liquid ??
                          const Color(0xFFD4AF37),
                      topNotes: perfume?.topNotes ?? [],
                      heartNotes: perfume?.heartNotes ?? [],
                      baseNotes: perfume?.baseNotes ?? [],
                      description:
                          descriptionController.text.trim(),
                      isNew: perfume?.isNew ?? true,
                      isBestseller:
                          perfume?.isBestseller ?? false,
                    );

                    Navigator.pop(dialogContext, editedPerfume);
                  },
                  child: const Text('Sačuvaj'),
                ),
              ],
            );
          },
        );
      },
    );

    if (result != null && mounted) {
      setState(() {
        if (index != null) {
          perfumes[index] = result;
        } else {
          perfumes.add(result);
        }
      });
    }

    nameController.dispose();
    brandController.dispose();
    priceController.dispose();
    descriptionController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Admin panel'),
          centerTitle: true,
          bottom: const TabBar(
            tabs: [
              Tab(
                icon: Icon(Icons.shopping_bag_outlined),
                text: 'Parfemi',
              ),
              Tab(
                icon: Icon(Icons.people_outline),
                text: 'Korisnici',
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => showPerfumeDialog(),
                      icon: const Icon(Icons.add),
                      label: const Text('Dodaj parfem'),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: perfumes.length,
                    itemBuilder: (context, index) {
                      final perfume = perfumes[index];

                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: perfume.liquid,
                            child: const Icon(
                              Icons.local_florist,
                              color: Colors.white,
                            ),
                          ),
                          title: Text(perfume.name),
                          subtitle: Text(
                            '${perfume.brand}\n'
                            '${perfume.basePrice} RSD',
                          ),
                          isThreeLine: true,
                          trailing: PopupMenuButton<String>(
                            onSelected: (value) {
                              if (value == 'edit') {
                                showPerfumeDialog(
                                  perfume: perfume,
                                  index: index,
                                );
                              } else if (value == 'delete') {
                                deletePerfume(index);
                              }
                            },
                            itemBuilder: (context) => [
                              const PopupMenuItem(
                                value: 'edit',
                                child: Text('Izmeni'),
                              ),
                              const PopupMenuItem(
                                value: 'delete',
                                child: Text('Obriši'),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),

            // TAB 2 - KORISNICI
            ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Icon(
                        user['isAdmin'] == true
                            ? Icons.admin_panel_settings
                            : Icons.person,
                      ),
                    ),
                    title: Text(user['name']),
                    subtitle: Text(
                      '${user['email']}\n'
                      '${user['isAdmin'] == true ? 'Administrator' : 'Korisnik'}',
                    ),
                    isThreeLine: true,
                    trailing: user['isAdmin'] == true
                        ? const Icon(
                            Icons.verified_user,
                            color: Colors.green,
                          )
                        : IconButton(
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Colors.red,
                            ),
                            onPressed: () => deleteUser(index),
                          ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
