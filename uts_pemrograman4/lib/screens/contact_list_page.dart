import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; //mengatur format tanggal
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:file_picker/file_picker.dart'; //berkas

class ContactListPage extends StatefulWidget {
  const ContactListPage({super.key});

  @override
  State<ContactListPage> createState() => _ContactListPageState();
}

class _ContactListPageState extends State<ContactListPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();

  DateTime? _selectedDate;
  Color _selectedColor = const Color(0xFF9DC08B);
  String? _selectedFilePath;
  String? _selectedFileName;

  Map<String, dynamic>? _editedContact;
  final List<Map<String, dynamic>> _contacts = []; //save dinamis data

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  // --- 1. FUNGSI PICKER ---
  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(1990),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _dateController.text = DateFormat('dd-MM-yyyy').format(picked);
      });
    }
  }

  void _pickColor() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Pilih Warna Kontak'),
          content: SingleChildScrollView(
            child: ColorPicker(
              pickerColor: _selectedColor,
              onColorChanged: (color) {
                setState(() {
                  _selectedColor = color;
                });
              },
              enableAlpha: false,
              pickerAreaHeightPercent: 0.7,
            ),
          ),
          actions: [
            TextButton(
              child: const Text('Simpan'),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }

  Future<void> _pickFile() async {
    try {
      final result = await FilePicker.pickFiles(type: FileType.any); //bisa pdf

      // Menggunakan result.isNotEmpty dan result.first 
      if (result.isNotEmpty && result.first.path != null) {
        setState(() {
          _selectedFilePath = result.first.path;
          _selectedFileName = result.first.name;
        });
      }
    } catch (e) {
      // Menangani error jika batal pilih
    }
  }

  // --- 2. FUNGSI CRUD & VALIDASI ---
  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // Validasi tambahan untuk Tanggal dan File 
      if (_selectedDate == null || _selectedFilePath == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Gagal: Tanggal dan Berkas wajib diisi!'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      final contactData = {
        'name': _nameController.text.trim(),
        'phone': _phoneController.text.trim(),
        'date': _dateController.text,
        'color': _selectedColor,
        'fileName': _selectedFileName,
        'filePath': _selectedFilePath,
      };

      setState(() {
        if (_editedContact != null) {
          // Update Mode
          final index = _contacts.indexOf(_editedContact!);
          _contacts[index] = contactData;
          _editedContact = null;
        } else {
          // Insert Mode
          _contacts.add(contactData); // Menambahkan kontak baru ke daftar
        }
      });

      _clearForm();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Kontak berhasil disimpan!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  void _clearForm() {
    _nameController.clear();
    _phoneController.clear();
    _dateController.clear();
    setState(() {
      _selectedDate = null;
      _selectedColor = const Color(0xFF9DC08B);
      _selectedFilePath = null;
      _selectedFileName = null;
      _editedContact = null;
    });
  }

  void _editContact(Map<String, dynamic> contact) {
    setState(() {
      _editedContact = contact;
      _nameController.text = contact['name'];
      _phoneController.text = contact['phone'];
      _dateController.text = contact['date'];
      _selectedColor = contact['color'];
      _selectedFileName = contact['fileName'];
      _selectedFilePath = contact['filePath'];
      _selectedDate = DateFormat('dd-MM-yyyy').parse(contact['date']);
    });
  }

  void _deleteContact(Map<String, dynamic> contact) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Hapus Kontak'),
          content: Text('Yakin ingin menghapus ${contact['name']}?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Batal', style: TextStyle(color: Colors.grey)),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _contacts.remove(contact);
                });
                Navigator.of(context).pop();
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('Kontak dihapus')));
              },
              child: const Text('Hapus', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  // Cek apakah ekstensi gambar
  bool _isImage(String path) {
    final ext = path.split('.').last.toLowerCase();
    return ext == 'jpg' || ext == 'jpeg' || ext == 'png';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('UTS'),
        centerTitle: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      labelText: 'Phone Number',
                      hintText: 'Awali dengan 62...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      filled: true,
                      fillColor: const Color(0xFF2A2A2A),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Nomor telepon wajib diisi';
                      }
                      // Validasi: Awalan 62, hanya angka, 8-13 digit
                      final regex = RegExp(r'^62\d{6,11}$');
                      if (!regex.hasMatch(value.trim())) {
                        return 'Awali 62, hanya angka, total 8-13 digit';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),

                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: 'Name',
                      hintText: 'Contoh: Al Yasmin',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      filled: true,
                      fillColor: const Color(0xFF2A2A2A),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Nama wajib diisi';
                      }
                      final regex = RegExp(r'^[A-Z][a-zA-Z ]*$');
                      if (!regex.hasMatch(value.trim())) {
                        return 'Huruf awal harus kapital';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),

                  TextFormField( //widget
                    controller: _dateController,
                    readOnly: true,
                    decoration: InputDecoration(
                      labelText: 'Date',
                      hintText: 'Pilih tanggal',
                      suffixIcon: const Icon(Icons.calendar_today),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      filled: true,
                      fillColor: const Color(0xFF2A2A2A),
                    ),
                    onTap: _pickDate,
                  ),
                  const SizedBox(height: 16),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Color',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 72,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: _selectedColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: ElevatedButton(
                      onPressed: _pickColor,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF19A9B8),
                        foregroundColor: Colors.black,
                      ),
                      child: const Text('Pick Color'),
                    ),
                  ),
                  const SizedBox(height: 16),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Pick Files',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: _pickFile,
                      icon: const Icon(Icons.attach_file),
                      label: const Text('Pick and Open File'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF19A9B8),
                        foregroundColor: Colors.black,
                      ),
                    ),
                  ),
                  if (_selectedFileName != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      'File Name: $_selectedFileName',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  const SizedBox(height: 18),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      if (_editedContact != null) ...[
                        ElevatedButton(
                          onPressed: _clearForm,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Cancel'),
                        ),
                        const SizedBox(width: 8),
                      ],
                      ElevatedButton(
                        onPressed: _submitForm,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF19A9B8),
                          foregroundColor: Colors.black,
                        ),
                        child: Text(
                          _editedContact != null ? 'Update' : 'Submit',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 26),
            Column(
              children: [
                const Text(
                  'List Contact',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                ),
                Container(
                  width: 140,
                  height: 4,
                  margin: const EdgeInsets.only(top: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE600),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // --- 3. TAMPILAN DAFTAR KONTAK ---
            _contacts.isEmpty
                ? const Text(
                    'Belum ada data',
                    style: TextStyle(color: Colors.grey),
                  )
                : Column(
                    children: _contacts.map((contact) {
                      final filePath = contact['filePath'] as String?;
                      final hasImage = filePath != null && _isImage(filePath);
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 7),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 15,
                              backgroundColor: contact['color'] as Color,
                              backgroundImage: hasImage
                                  ? FileImage(File(filePath))
                                  : null,
                              child: hasImage
                                  ? null
                                  : const Icon(
                                      Icons.person,
                                      color: Colors.white,
                                      size: 18,
                                    ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    contact['name'] as String,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                  Text(
                                    contact['phone'] as String,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  Text(
                                    contact['date'] as String,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Container(
                                    height: 9,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: contact['color'] as Color,
                                      borderRadius: BorderRadius.circular(8),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withValues(
                                            alpha: 0.2,
                                          ),
                                          blurRadius: 2,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              padding: const EdgeInsets.only(left: 8),
                              constraints: const BoxConstraints(),
                              icon: const Icon(
                                Icons.edit,
                                size: 19,
                                color: Color(0xFF80CBC4),
                              ),
                              onPressed: () => _editContact(contact),
                            ),
                            const SizedBox(width: 14),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                              icon: const Icon(
                                Icons.delete,
                                size: 18,
                                color: Color(0xFFFF8A80),
                              ),
                              onPressed: () => _deleteContact(contact),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
          ],
        ),
      ),
    );
  }
}
