import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';

class CountryPickerField extends StatelessWidget {
  final String label;
  final Country? selectedCountry;
  final ValueChanged<Country> onSelect;

  const CountryPickerField({
    super.key,
    required this.label,
    required this.selectedCountry,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'WorkSans',
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: () {
            showCountryPicker(
              context: context,
              showPhoneCode: false,
              onSelect: onSelect,
              countryListTheme: CountryListThemeData(
                flagSize: 24,
                backgroundColor: Theme.of(context).cardColor,
                textStyle: TextStyle(
                  fontSize: 16,
                  color: Theme.of(context).textTheme.bodyMedium?.color,
                ),
                bottomSheetHeight: 500,
                inputDecoration: const InputDecoration(
                  labelText: 'Search country',
                  prefixIcon: Icon(Icons.search),
                ),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey),
            ),
            child: Row(
              children: [
                if (selectedCountry != null)
                  Text(
                    selectedCountry!.flagEmoji,
                    style: const TextStyle(fontSize: 20),
                  ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    selectedCountry?.displayNameNoCountryCode ??
                        'Select country',
                    style: const TextStyle(fontFamily: 'WorkSans'),
                  ),
                ),
                const Icon(Icons.arrow_drop_down),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
