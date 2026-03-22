import 'package:flutter/material.dart';

class PersonalDetailsSection extends StatelessWidget {
  const PersonalDetailsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Personal details',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        
        _buildTextField('Full Name', isRequired: true),
        
        _buildTextField('Job Title'),
        _buildTextField('Department'),
        _buildTextField('Company'),
        _buildTextField('Headline'),
        
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: _buildTextField('Accreditations'),
            ),
            const SizedBox(width: 16),
            Padding(
              padding: const EdgeInsets.only(bottom: 4), 
              child: SizedBox(
                height: 36,
                width: 70,  
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[700],
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: EdgeInsets.zero, 
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Add', 
                    style: TextStyle(
                      fontSize: 14, 
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTextField(String label, {bool isRequired = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: TextFormField(
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.black38, fontSize: 14),
          filled: false, 
          contentPadding: const EdgeInsets.symmetric(vertical: 8),
          
          suffixIcon: isRequired 
              ? const Icon(Icons.keyboard_arrow_down, color: Colors.orangeAccent, size: 30) 
              : null,
          
          enabledBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.black87, width: 1.0),
          ),
          
          focusedBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.black87, width: 1.5),
          ),
          
          border: const UnderlineInputBorder(),
        ),
      ),
    );
  }
}