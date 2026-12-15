# Naskah Presentasi UTS Pemrograman IV

## Aplikasi Kontak Sederhana dengan Flutter

**Nama:** Al Yasmin Assa'diyah  
**NPM:** 714240014

Naskah ini berisi alur presentasi, potongan kode untuk ditunjukkan, dan contoh pertanyaan yang mungkin ditanyakan dosen. Potongan kode dipilih dari file aplikasi agar mudah dicari saat presentasi.

---

## 1. Pembukaan

**Naskah yang disampaikan:**

> Selamat pagi/siang, Bapak/Ibu Dosen. Perkenalkan, saya Al Yasmin Assa'diyah, NPM 714240014. Pada kesempatan ini saya akan mempresentasikan aplikasi UTS Pemrograman IV yang saya buat menggunakan Flutter. Aplikasi ini memiliki halaman Home dan halaman pengelolaan kontak. Di halaman kontak, pengguna dapat mengisi data, memilih tanggal, warna, dan berkas, lalu menambahkan, mengedit, atau menghapus kontak.

---

## 2. Titik awal aplikasi

**File:** `lib/main.dart`

```dart
void main() {
  runApp(const UTSApp());
}
```

**Naskah yang disampaikan:**

> Aplikasi dimulai dari fungsi `main`. Fungsi ini menjalankan widget utama `UTSApp` menggunakan `runApp`.

---

## 3. Widget utama dan tema aplikasi

**File:** `lib/main.dart`

```dart
class UTSApp extends StatelessWidget {
  const UTSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UTS Pemrograman IV',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        primaryColor: const Color(0xFF9DC08B),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF9DC08B),
          secondary: Color(0xFF39FF14),
          surface: Color(0xFF1E1E1E),
        ),
        useMaterial3: true,
      ),
      home: const MainNavigation(),
    );
  }
}
```

**Naskah yang disampaikan:**

> `UTSApp` adalah widget utama aplikasi dan menggunakan `StatelessWidget` karena konfigurasi ini tidak memiliki state yang berubah. `MaterialApp` mengatur judul, tema gelap, skema warna, dan halaman awal aplikasi. Warna aksen yang digunakan antara lain sage green dan hijau neon.

---

## 4. Navigasi halaman Home dan Kontak

**File:** `lib/main.dart`

```dart
class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomePage(),
    ContactListPage(),
  ];
```

```dart
body: IndexedStack(
  index: _currentIndex,
  children: _pages,
),
```

```dart
onTap: (index) {
  setState(() {
    _currentIndex = index;
  });
},
```

**Naskah yang disampaikan:**

> Navigasi menggunakan dua halaman yang disimpan di dalam list `_pages`, yaitu Home dan Kontak. `IndexedStack` menampilkan halaman sesuai nilai `_currentIndex`. Ketika pengguna menekan salah satu menu bawah, `onTap` memanggil `setState` dan memperbarui indeks halaman. Saya menggunakan `StatefulWidget` karena halaman yang sedang dipilih dapat berubah.

---

## 5. Halaman Home

**File:** `lib/screens/home_page.dart`

```dart
body: SingleChildScrollView(
  padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      // Konten halaman Home
    ],
  ),
),
```

Contoh konten identitas yang ditampilkan:

```dart
Text('Al Yasmin Assa\'diyah'),
Text('NPM: 714240014'),
```

**Naskah yang disampaikan:**

> Halaman Home menampilkan profil singkat, identitas mahasiswa, informasi aplikasi, dan ringkasan fitur. `SingleChildScrollView` membuat konten dapat digulir jika ukurannya melebihi layar. Konten diatur menggunakan `Column`.

Kartu ringkasan fitur dibuat menggunakan widget khusus `_InfoCard`, yang menerima ikon, judul, dan keterangan. Dengan begitu, susunan kartu dapat digunakan kembali.

---

## 6. Formulir dan state halaman Kontak

**File:** `lib/screens/contact_list_page.dart`

```dart
class ContactListPage extends StatefulWidget {
  const ContactListPage({super.key});

  @override
  State<ContactListPage> createState() => _ContactListPageState();
}
```

```dart
final _formKey = GlobalKey<FormState>();

final TextEditingController _nameController = TextEditingController();
final TextEditingController _phoneController = TextEditingController();
final TextEditingController _dateController = TextEditingController();

DateTime? _selectedDate;
Color _selectedColor = const Color(0xFF9DC08B);
String? _selectedFilePath;
String? _selectedFileName;

Map<String, dynamic>? _editedContact;
final List<Map<String, dynamic>> _contacts = [];
```

**Naskah yang disampaikan:**

> Halaman Kontak menggunakan `StatefulWidget` karena data dan tampilannya berubah mengikuti interaksi pengguna. Controller digunakan untuk membaca dan mengatur isi field. `_contacts` menyimpan daftar kontak selama aplikasi berjalan. Variabel lain menyimpan tanggal, warna, berkas yang dipilih, dan kontak yang sedang diedit.

---

## 7. Validasi nomor telepon dan nama

**File:** `lib/screens/contact_list_page.dart`

Validasi nomor telepon:

```dart
final regex = RegExp(r'^62\d{6,11}$');
if (!regex.hasMatch(value.trim())) {
  return 'Awali 62, hanya angka, total 8-13 digit';
}
return null;
```

Validasi nama:

```dart
final regex = RegExp(r'^[A-Z][a-zA-Z ]*$');
if (!regex.hasMatch(value.trim())) {
  return 'Huruf awal harus kapital';
}
return null;
```

**Naskah yang disampaikan:**

> Formulir memvalidasi nomor telepon dan nama. Nomor telepon harus diawali `62`, dilanjutkan angka, dengan panjang total 8 sampai 13 digit. Nama harus dimulai dengan huruf kapital dan hanya berisi huruf atau spasi. Jika input tidak sesuai, validator mengembalikan pesan kesalahan.

---

## 8. Memilih tanggal

**File:** `lib/screens/contact_list_page.dart`

```dart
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
```

**Naskah yang disampaikan:**

> Tanggal dipilih menggunakan `showDatePicker`. Kalau pengguna memilih tanggal, nilainya disimpan pada `_selectedDate` dan ditampilkan dalam format `dd-MM-yyyy`. `setState` memperbarui state halaman setelah pilihan dibuat.

---

## 9. Memilih warna

**File:** `lib/screens/contact_list_page.dart`

```dart
ColorPicker(
  pickerColor: _selectedColor,
  onColorChanged: (color) {
    setState(() {
      _selectedColor = color;
    });
  },
  enableAlpha: false,
  pickerAreaHeightPercent: 0.7,
)
```

**Naskah yang disampaikan:**

> Pengguna dapat memilih warna kontak melalui `ColorPicker`. Nilai warna yang dipilih disimpan ke `_selectedColor`, kemudian digunakan pada tampilan kontak.

---

## 10. Memilih berkas dan validasi sebelum menyimpan

**File:** `lib/screens/contact_list_page.dart`

Pemilih berkas:

```dart
final result = await FilePicker.pickFiles(type: FileType.any);

if (result.isNotEmpty && result.first.path != null) {
  setState(() {
    _selectedFilePath = result.first.path;
    _selectedFileName = result.first.name;
  });
}
```

Pemeriksaan tanggal dan berkas wajib diisi:

```dart
if (_selectedDate == null || _selectedFilePath == null) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Gagal: Tanggal dan Berkas wajib diisi!'),
      backgroundColor: Colors.red,
    ),
  );
  return;
}
```

**Naskah yang disampaikan:**

> Pemilihan berkas dilakukan menggunakan package `file_picker`. Nama dan path berkas yang dipilih disimpan ke state. Sebelum kontak disimpan, tanggal dan berkas wajib sudah dipilih. Jika salah satunya belum ada, aplikasi menampilkan pesan bahwa data belum lengkap.

> Pada kode saat ini, pemilih berkas memilih berkas dari perangkat; tombol tersebut tidak membuka berkas di aplikasi eksternal.

---

## 11. Menyimpan kontak: tambah dan edit

**File:** `lib/screens/contact_list_page.dart`

Data kontak disusun:

```dart
final contactData = {
  'name': _nameController.text.trim(),
  'phone': _phoneController.text.trim(),
  'date': _dateController.text,
  'color': _selectedColor,
  'fileName': _selectedFileName,
  'filePath': _selectedFilePath,
};
```

Data ditambahkan atau diperbarui:

```dart
setState(() {
  if (_editedContact != null) {
    final index = _contacts.indexOf(_editedContact!);
    _contacts[index] = contactData;
    _editedContact = null;
  } else {
    _contacts.add(contactData);
  }
});
```

**Naskah yang disampaikan:**

> Setelah validasi berhasil, data formulir disusun menjadi `contactData`. Jika `_editedContact` berisi kontak yang sedang diedit, data pada indeks kontak tersebut diperbarui. Jika tidak sedang mengedit, data baru ditambahkan ke `_contacts`. Setelah itu formulir dikosongkan.

---

## 12. Menampilkan gambar atau ikon avatar

**File:** `lib/screens/contact_list_page.dart`

```dart
bool _isImage(String path) {
  final ext = path.split('.').last.toLowerCase();
  return ext == 'jpg' || ext == 'jpeg' || ext == 'png';
}
```

```dart
final filePath = contact['filePath'] as String?;
final hasImage = filePath != null && _isImage(filePath);

CircleAvatar(
  radius: 15,
  backgroundColor: contact['color'] as Color,
  backgroundImage: hasImage ? FileImage(File(filePath)) : null,
  child: hasImage
      ? null
      : const Icon(
          Icons.person,
          color: Colors.white,
          size: 18,
        ),
)
```

**Naskah yang disampaikan:**

> Saat daftar kontak ditampilkan, aplikasi memeriksa ekstensi berkas. Jika JPG, JPEG, atau PNG, gambar dipakai sebagai avatar. Jika bukan gambar, `backgroundImage` bernilai `null` dan avatar menampilkan ikon orang. Nama serta path berkas tetap menjadi bagian dari data kontak.

---

## 13. Mengedit dan menghapus kontak

**Naskah yang disampaikan:**

> Tombol edit memanggil fungsi `_editContact`, yang mengisi kembali field formulir menggunakan data kontak yang dipilih. Tombol hapus memanggil `_deleteContact`. Sebelum data dihapus, aplikasi menampilkan dialog konfirmasi. Jika pengguna mengonfirmasi, kontak dihapus dari list dan tampilan diperbarui.

Saat demo, tunjukkan fungsi `_editContact` dan `_deleteContact` di `lib/screens/contact_list_page.dart`, kemudian demonstrasikan menambah, mengedit, dan menghapus satu kontak.

---

## 14. Penutup

**Naskah yang disampaikan:**

> Demikian presentasi aplikasi UTS Pemrograman IV yang saya buat. Aplikasi ini menerapkan layout Flutter, navigasi antarhalaman, state, validasi form, pemilihan tanggal dan warna, pemilihan berkas, serta operasi tambah, edit, dan hapus kontak. Saat ini data kontak disimpan sementara di dalam list aplikasi dan belum menggunakan database. Terima kasih.

---

## 15. Pertanyaan dosen yang mungkin muncul

### “Data kontak disimpan di mana? Apakah tetap ada setelah aplikasi ditutup?”

> Saat ini data disimpan di list `_contacts` selama aplikasi berjalan. Data belum disimpan ke database atau penyimpanan permanen, sehingga bisa hilang setelah aplikasi ditutup.

### “Tombolnya bertuliskan ‘Pick and Open File’. Apakah berkasnya benar-benar dibuka?”

> Berkas bisa dipilih. Jika berkasnya JPG, JPEG, atau PNG, gambarnya ditampilkan sebagai avatar kontak. Namun, kode saat ini tidak membuka berkas di aplikasi eksternal. Jadi kata “Open” pada label tombol belum menggambarkan fungsi yang dilakukan kode.

### “Apa yang terjadi kalau memilih berkas bukan gambar?”

> Nama dan path berkas tetap disimpan bersama data kontak. Saat kontak ditampilkan, aplikasi memeriksa ekstensi berkas. Jika bukan JPG, JPEG, atau PNG, avatar menampilkan ikon orang dan bukan pratinjau berkas.

### “Jadi file JPG bisa digunakan?”

> Ya. JPG dapat dipilih, lalu jika path berkas tersedia, gambarnya digunakan sebagai avatar kontak. Fitur ini menampilkan gambar di dalam daftar kontak, bukan membuka berkas menggunakan aplikasi lain.

### “Bagaimana aplikasi membedakan gambar dan berkas lain?”

> Fungsi `_isImage` mengambil ekstensi dari path, mengubahnya menjadi huruf kecil, lalu membandingkannya dengan `jpg`, `jpeg`, atau `png`.

### “Kenapa halaman Kontak menggunakan `StatefulWidget`, sedangkan Home menggunakan `StatelessWidget`?”

> Halaman Kontak memiliki data dan tampilan yang berubah saat pengguna mengisi formulir, memilih tanggal atau warna, dan mengelola kontak. Karena itu halaman tersebut menggunakan `StatefulWidget`. Home menampilkan konten yang relatif tetap, sehingga menggunakan `StatelessWidget`.

### “Apa fungsi `setState`?”

> `setState` memberi tahu Flutter bahwa state berubah sehingga widget terkait dibangun ulang dan tampilan mengikuti data terbaru.

### “Bagaimana aturan validasi nomor telepon?”

> Nomor harus diawali `62`, diikuti 6 sampai 11 angka. Jadi panjang total yang diterima adalah 8 sampai 13 digit.

### “Apakah nama harus diawali huruf kapital?”

> Ya. Validator nama menggunakan pola yang mengharuskan karakter pertama berupa huruf kapital, lalu hanya mengizinkan huruf dan spasi.

### “Apakah tanggal dan berkas wajib diisi?”

> Ya. Sebelum menyimpan atau memperbarui kontak, kode memeriksa apakah tanggal dan path berkas sudah dipilih. Jika belum, aplikasi menampilkan pesan gagal.

### “Apa bedanya proses tambah dan edit?”

> Jika tidak ada kontak yang sedang diedit, data baru ditambahkan ke `_contacts`. Jika ada `_editedContact`, data kontak pada indeks yang sesuai diperbarui.

### “Apakah kontak tetap ada ketika berpindah tab?”

> Navigasi menggunakan `IndexedStack` untuk menampilkan halaman berdasarkan indeks. Selama aplikasi tetap berjalan, halaman dan state-nya dipertahankan saat berpindah tab.

### “Apakah aplikasi ini memakai database?”

> Belum. Data kontak masih disimpan sementara di list dalam memori aplikasi.

### “Apakah aplikasi berjalan di web?”

> Implementasi avatar menggunakan `dart:io` dan `FileImage` untuk membaca gambar dari path lokal. Jadi dukungan web perlu penanganan yang berbeda, dan fokus implementasi ini adalah aplikasi mobile.

---

## 16. Pertanyaan yang perlu dijawab sambil menunjukkan kode

Jika dosen meminta bukti di source code, buka file yang disebutkan dan cari potongan berikut. Tidak semua pertanyaan mengharuskan demonstrasi kode, tetapi potongan ini dapat membantu menjelaskan jawaban dengan jelas.

### A. “Data kontak disimpan di mana?”

**File:** `lib/screens/contact_list_page.dart`

```dart
Map<String, dynamic>? _editedContact;
final List<Map<String, dynamic>> _contacts = [];
```

**Jawaban:**

> Data kontak disimpan sementara di list `_contacts` selama aplikasi berjalan. Belum ada database atau penyimpanan permanen, jadi data dapat hilang setelah aplikasi ditutup.

### B. “Apakah tombol Pick and Open File benar-benar membuka berkas?”

**File:** `lib/screens/contact_list_page.dart`

```dart
final result = await FilePicker.pickFiles(type: FileType.any);

if (result.isNotEmpty && result.first.path != null) {
  setState(() {
    _selectedFilePath = result.first.path;
    _selectedFileName = result.first.name;
  });
}
```

**Jawaban:**

> Kode ini memilih berkas lalu menyimpan nama dan path-nya. Kode belum membuka berkas di aplikasi eksternal.

### C. “Apa yang terjadi jika berkas bukan gambar? Apakah JPG dapat digunakan?”

**File:** `lib/screens/contact_list_page.dart`

```dart
bool _isImage(String path) {
  final ext = path.split('.').last.toLowerCase();
  return ext == 'jpg' || ext == 'jpeg' || ext == 'png';
}
```

```dart
final filePath = contact['filePath'] as String?;
final hasImage = filePath != null && _isImage(filePath);

CircleAvatar(
  radius: 15,
  backgroundColor: contact['color'] as Color,
  backgroundImage: hasImage ? FileImage(File(filePath)) : null,
  child: hasImage
      ? null
      : const Icon(
          Icons.person,
          color: Colors.white,
          size: 18,
        ),
)
```

**Jawaban:**

> JPG, JPEG, dan PNG dapat ditampilkan sebagai avatar. Jika berkas bukan gambar, avatar menampilkan ikon orang. Nama dan path berkas tetap disimpan di data kontak.

### D. “Mengapa halaman Kontak menggunakan StatefulWidget?”

**File:** `lib/screens/contact_list_page.dart`

```dart
class ContactListPage extends StatefulWidget {
  const ContactListPage({super.key});

  @override
  State<ContactListPage> createState() => _ContactListPageState();
}
```

Bandingkan dengan halaman Home di `lib/screens/home_page.dart`:

```dart
class HomePage extends StatelessWidget {
  const HomePage({super.key});
```

**Jawaban:**

> Halaman Kontak mengubah data dan tampilan saat pengguna berinteraksi, sehingga memerlukan state. Halaman Home menampilkan konten yang relatif tetap.

### E. “Apa fungsi setState?”

**File:** `lib/screens/contact_list_page.dart`

```dart
setState(() {
  if (_editedContact != null) {
    final index = _contacts.indexOf(_editedContact!);
    _contacts[index] = contactData;
    _editedContact = null;
  } else {
    _contacts.add(contactData);
  }
});
```

**Jawaban:**

> `setState` memberi tahu Flutter bahwa data berubah, sehingga tampilan dibangun ulang dan menunjukkan data terbaru.

### F. “Bagaimana validasi nomor telepon dan nama dilakukan?”

**File:** `lib/screens/contact_list_page.dart`

Validasi nomor telepon:

```dart
final regex = RegExp(r'^62\d{6,11}$');
if (!regex.hasMatch(value.trim())) {
  return 'Awali 62, hanya angka, total 8-13 digit';
}
```

Validasi nama:

```dart
final regex = RegExp(r'^[A-Z][a-zA-Z ]*$');
if (!regex.hasMatch(value.trim())) {
  return 'Huruf awal harus kapital';
}
```

**Jawaban:**

> Nomor harus diawali 62 dan memiliki total 8 sampai 13 digit. Nama harus dimulai dengan huruf kapital dan hanya berisi huruf atau spasi.

### G. “Apakah tanggal dan berkas wajib diisi?”

**File:** `lib/screens/contact_list_page.dart`

```dart
if (_selectedDate == null || _selectedFilePath == null) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Gagal: Tanggal dan Berkas wajib diisi!'),
      backgroundColor: Colors.red,
    ),
  );
  return;
}
```

**Jawaban:**

> Ya. Jika tanggal atau berkas belum dipilih, proses penyimpanan berhenti dan aplikasi menampilkan pesan.

### H. “Apa perbedaan tambah dan edit kontak?”

**File:** `lib/screens/contact_list_page.dart`

```dart
if (_editedContact != null) {
  final index = _contacts.indexOf(_editedContact!);
  _contacts[index] = contactData;
  _editedContact = null;
} else {
  _contacts.add(contactData);
}
```

**Jawaban:**

> Jika `_editedContact` berisi kontak yang sedang diedit, data lama diperbarui. Jika tidak, data baru ditambahkan ke list.

### I. “Bagaimana navigasi berpindah antara Home dan Kontak?”

**File:** `lib/main.dart`

```dart
final List<Widget> _pages = const [
  HomePage(),
  ContactListPage(),
];
```

```dart
body: IndexedStack(
  index: _currentIndex,
  children: _pages,
),
```

```dart
onTap: (index) {
  setState(() {
    _currentIndex = index;
  });
},
```

**Jawaban:**

> `_currentIndex` menentukan halaman yang ditampilkan. Saat menu ditekan, indeks berubah dan `IndexedStack` menampilkan halaman yang sesuai.

---

## Urutan demo yang disarankan

1. Tampilkan halaman Home dan jelaskan identitas serta ringkasan fitur.
2. Tekan tab Kontak.
3. Isi nomor telepon dengan awalan `62` dan nama dengan huruf awal kapital.
4. Pilih tanggal.
5. Pilih warna.
6. Pilih file JPG untuk menunjukkan avatar gambar.
7. Tekan Submit dan tunjukkan kontak yang muncul.
8. Jika waktu cukup, edit kontak lalu hapus untuk menunjukkan konfirmasi.
9. Jika ditanya tentang file selain gambar, jelaskan bahwa avatar akan memakai ikon orang.
