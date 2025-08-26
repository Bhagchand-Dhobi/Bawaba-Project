import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../Getx_controller/My_address_controller/my_addresses_controller.dart';

class Myaddresses extends StatelessWidget {
  final MyAddressesController controller = Get.put(MyAddressesController());

  // 👇 Static address data list
  final List<Map<String, String>> addresses = [
    {
      'name': 'Fayrouz Ahmed',
      'label': 'Home',
      'address': 'Block 5, Street 5, Building 30 Hawali, Kuwait City',
      'phone': '+965 8888 5555',
      'flag': '🇰🇼',
    },
    // Aage aur address add kar sakte ho
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Addresses")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add),
                label: const Text("Add New Address"),
              ),
              const SizedBox(height: 20),
              const Text("Default Address", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Obx(() => ListView.builder(
                itemCount: addresses.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  final item = addresses[index];
                  final isSelected = controller.selectedAddressIndex.value == index;
          
                  return Card(
                    color: isSelected ? Colors.blue.shade50 : Colors.white,
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: Radio(
                        value: index,
                        groupValue: controller.selectedAddressIndex.value,
                        onChanged: (_) => controller.selectAddress(index),
                      ),
                      title: Row(
                        children: [
                          Text(item['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.blue.shade100,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(item['label']!, style: const TextStyle(fontSize: 12)),
                          ),
                        ],
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item['address']!),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              Text(item['flag']!, style: const TextStyle(fontSize: 18)),
                              const SizedBox(width: 5),
                              Text(item['phone']!),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              OutlinedButton(
                                onPressed: (){},
                                child: const Text("Edit"),
                              ),
                              const SizedBox(width: 10),
                              ElevatedButton(
                                onPressed: (){},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red.shade100,
                                ),
                                child: const Text("Delete", style: TextStyle(color: Colors.red)),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              )),
            ],
          ),
        ),
      ),
    );
  }
}
