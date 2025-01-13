import 'package:flutter/material.dart';

// Address data model
class AddressData {
  final String address;

  AddressData(this.address);
}

// Example data for addresses
final List<AddressData> _allAddressData = [
  AddressData('123 Main Street, Springfield'),
  AddressData('456 Elm Street, Gotham'),
  AddressData('789 Maple Avenue, Metropolis'),
  AddressData('101 Oak Lane, Smallville'),
];

List<AddressData> _filteredAddressData = List.from(_allAddressData);

void _runFilter(String enteredKeyword) {
  if (enteredKeyword.isEmpty) {
    _filteredAddressData = []; // Keep empty list when search is empty
  } else {
    _filteredAddressData = _allAddressData
        .where((data) =>
            data.address.toLowerCase().contains(enteredKeyword.toLowerCase()))
        .toList();
  }
}

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.transparent,
      ),
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 255, 255, 255),
                Color(0xFF6DBF80),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SearchPage(),
          ),
        ),
      ),
    );
  }
}

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  // Variable to store the selected address
  AddressData? _selectedAddress;

  // Toggle address selection (deselect if already selected, select the new one)
  void _toggleAddressSelection(AddressData address) {
    setState(() {
      if (_selectedAddress == address) {
        _selectedAddress = null; // Deselect if the same address is clicked
      } else {
        _selectedAddress = address; // Select the new address
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            onChanged: (value) {
              setState(() {
                _runFilter(value); // Run the filter when the text changes
              });
            },
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              hintText: 'Search for an address',
              hintStyle: const TextStyle(
                color: Color(0xFFE0E0E0),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Only display the selected address if one is selected
        if (_selectedAddress != null) ...[
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF6DBF80),
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              title: Text(
                _selectedAddress!.address, // Show the selected address
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                _toggleAddressSelection(
                    _selectedAddress!); // Deselect the address
              },
              trailing: const Icon(
                Icons.check,
                color: Colors.white,
              ),
            ),
          ),
        ] else if (_filteredAddressData.isNotEmpty) ...[
          // Only show the filtered list of addresses if the search is not empty
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF6DBF80),
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _filteredAddressData.length,
              itemBuilder: (context, index) {
                final data = _filteredAddressData[index];
                return ListTile(
                  title: Text(
                    data.address,
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: () {
                    _toggleAddressSelection(data); // Select the address
                  },
                );
              },
            ),
          ),
        ],
        // If no results found and search is empty, show a message
        if (_filteredAddressData.isEmpty && _selectedAddress == null) ...[
          const Center(
            child: Text('No addresses found or nothing selected'),
          ),
        ]
      ],
    );
  }
}
