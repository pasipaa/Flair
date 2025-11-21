import 'package:flutter/material.dart';

// Definisi model data untuk Aksesori
class AccessoryData {
  final String image;
  final String title;
  final String desc;
  final int rating;

  AccessoryData({
    required this.image,
    required this.title,
    required this.desc,
    required this.rating,
  });
}

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int currentIndex = 0;

  // LIST DATA ASLI (Dipindahkan ke dalam State)
  List<AccessoryData> accessories = [
    AccessoryData(
      image: "assets/pita.jpeg",
      title: "Pita untuk rambut",
      desc: "Pita cantik untuk menghiasi rambutmu, buat tampilanmu makin lucu!",
      rating: 4,
    ),
    AccessoryData(
      image: "assets/jepitan.jpeg",
      title: "Jepitan bintang",
      desc: "Jepitan lucu untuk menghiasi rambutmu, desainnya sangat unik!",
      rating: 5,
    ),
    AccessoryData(
      image: "assets/kujj.jpeg",
      title: "Kacamata Hello Kitty",
      desc: "Kacamata hello kitty yang lucu, pasti cocok untuk adik-adik!",
      rating: 4,
    ),
  ];

  // ==========================================================
  //             FUNGSI MANAJEMEN DATA (CRUD)                //
  // ==========================================================

  // CREATE: Menambah data baru
  void _addAccessory(AccessoryData newAccessory) {
    setState(() {
      accessories.insert(0, newAccessory); // Tambahkan di posisi paling atas
    });
    Navigator.pop(context); // Tutup modal
  }

  // UPDATE: Memperbarui data yang sudah ada
  void _updateAccessory(int index, AccessoryData updatedAccessory) {
    setState(() {
      accessories[index] = updatedAccessory;
    });
    Navigator.pop(context); // Tutup modal
  }

  // DELETE: Menghapus data
  void _deleteAccessory(int index) {
    setState(() {
      accessories.removeAt(index);
    });
    // Tampilkan notifikasi
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Penilaian berhasil dihapus.')),
    );
  }

  // ==========================================================
  //             FUNGSI MENAMPILKAN MODAL                    //
  // ==========================================================

  // Menampilkan modal TAMBAH
  void _showAddRatingSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, 
      backgroundColor: Colors.transparent,
      builder: (context) {
        return _AddRatingContent(onSave: _addAccessory); 
      },
    );
  }

  // Menampilkan modal UPDATE
  void _showUpdateRatingSheet(int index, AccessoryData data) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, 
      backgroundColor: Colors.transparent,
      builder: (context) {
        return _UpdateRatingContent(
          initialData: data,
          onUpdate: (updatedData) => _updateAccessory(index, updatedData),
        );
      },
    );
  }

  // Menampilkan pop-up menu OPSI
  void _showOptions(BuildContext cardContext, int index, AccessoryData data) {
    final RenderBox renderBox = cardContext.findRenderObject()! as RenderBox;
    final offset = renderBox.localToGlobal(Offset.zero);

    showMenu<String>(
      context: context,
      position: RelativeRect.fromLTRB(
        offset.dx + renderBox.size.width - 40, // X position (ujung kanan kartu)
        offset.dy + 40, // Y position (di bawah tombol)
        offset.dx,
        offset.dy,
      ),
      items: <PopupMenuEntry<String>>[
        const PopupMenuItem<String>(
          value: 'update',
          child: Text('Update'),
        ),
        const PopupMenuItem<String>(
          value: 'delete',
          child: Text('Delete'),
        ),
      ],
    ).then((String? value) {
      if (value == 'update') {
        _showUpdateRatingSheet(index, data);
      } else if (value == 'delete') {
        _deleteAccessory(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      // ======================= BODY ===========================
      body: Column(
        children: [
          // ======================= HEADER =======================
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(left: 20, right: 10, top: 40, bottom: 16), 
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFB47979), Color(0xFFF0B3B3)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Logo (Kiri)
                Image.asset(
                  'assets/logoo1.png',
                  height: 45,
                ),
                // Tombol Plus (Kanan)
                IconButton(
                  icon: const Icon(Icons.add_circle_outline, color: Colors.white, size: 30),
                  onPressed: _showAddRatingSheet, 
                ),
              ],
            ),
          ),

          // TITLE ===========================================================
          const Padding(
            padding: EdgeInsets.only(left: 20, top: 20, bottom: 10),
            child: Row(
              children: [
                Text(
                  "Rate the accessories!",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          // LIST ============================================================
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: accessories.length,
              itemBuilder: (context, index) {
                final item = accessories[index];
                return accessoryCard(
                  image: item.image,
                  title: item.title,
                  desc: item.desc,
                  rating: item.rating,
                  // Tambahkan opsi update/delete
                  onOptionTap: (cardContext) => _showOptions(cardContext, index, item),
                );
              },
            ),
          ),
        ],
      ),

      // ======================= NAVBAR BARU ===========================
      bottomNavigationBar: Container(
        height: 60,
        margin: const EdgeInsets.symmetric(horizontal: 25, vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          gradient: const LinearGradient(
            colors: [Color(0xFFB47979), Color(0xFFF0B3B3)],
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            navButton(
              context: context,
              route: '/home',
              icon: Icons.home,
              label: "Home",
              active: currentIndex == 0,
              onTap: () => setState(() => currentIndex = 0),
            ),
            navButton(
              context: context,
              route: '/news',
              icon: Icons.article,
              label: "News",
              active: currentIndex == 1,
              onTap: () {
                setState(() => currentIndex = 1);
                Navigator.pushReplacementNamed(context, '/news');
              },
            ),
            navButton(
              context: context,
              route: '/profile',
              icon: Icons.person,
              label: "Profile",
              active: currentIndex == 2,
              onTap: () {
                setState(() => currentIndex = 2);
                Navigator.pushReplacementNamed(context, '/profile');
              },
            ),
          ],
        ),
      ),
    );
  }
}

// =======================================================================
//                     WIDGET MODAL TAMBAH PENILAIAN                     //
// =======================================================================

// Modal untuk Tambah (Create)
class _AddRatingContent extends StatefulWidget {
  final Function(AccessoryData) onSave;

  const _AddRatingContent({required this.onSave});

  @override
  State<_AddRatingContent> createState() => __AddRatingContentState();
}

class __AddRatingContentState extends State<_AddRatingContent> {
  int _selectedRating = 0;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  final String _imagePlaceholder = ''; // Placeholder gambar
  
  void _handleUpload() {
    if (_nameController.text.isNotEmpty && _selectedRating > 0) {
      final newAccessory = AccessoryData(
        image: _imagePlaceholder,
        title: _nameController.text,
        desc: _descController.text.isNotEmpty ? _descController.text : "Tidak ada deskripsi.",
        rating: _selectedRating,
      );
      widget.onSave(newAccessory);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama aksesoris dan rating harus diisi!')),
      );
    }
  }

  Widget _buildTextField({required TextEditingController controller, required String hint, int maxLines = 1}) {
    // Implementasi _buildTextField
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey),
        filled: true,
        fillColor: Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Tambah penilaian", // Judul: Tambah
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3E4A48),
                    ),
                  ),
                  GestureDetector(
                    onTap: _handleUpload,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFB47979),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Text(
                        "Upload",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // INPUT
              _buildTextField(controller: _nameController, hint: "Nama aksesoris.."),
              const SizedBox(height: 16),
              _buildTextField(controller: _descController, hint: "Deskripsi..", maxLines: 4),
              const SizedBox(height: 16),

              // UPLOAD FOTO
              const Text(
                "Upload foto disini..",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF3E4A48),
                ),
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: Colors.grey[300]!,
                    width: 1,
                  ),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.cloud_upload_outlined,
                      size: 60,
                      color: Colors.grey,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // RATING Bintang
              const Center(
                child: Text(
                  "Beri penilaian..",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF3E4A48),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(
                    5,
                    (index) => GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedRating = index + 1;
                        });
                      },
                      child: Icon(
                        Icons.star,
                        color: index < _selectedRating ? Colors.amber : Colors.grey[400],
                        size: 35,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// =======================================================================
//                     WIDGET MODAL UPDATE PENILAIAN                     //
// =======================================================================

// Modal untuk Update (Update) - Mirip dengan Add, tetapi dengan data awal
class _UpdateRatingContent extends StatefulWidget {
  final AccessoryData initialData;
  final Function(AccessoryData) onUpdate;

  const _UpdateRatingContent({required this.initialData, required this.onUpdate});

  @override
  State<_UpdateRatingContent> createState() => __UpdateRatingContentState();
}

class __UpdateRatingContentState extends State<_UpdateRatingContent> {
  late int _selectedRating;
  late TextEditingController _nameController;
  late TextEditingController _descController;
  final String _imagePlaceholder = ''; 

  @override
  void initState() {
    super.initState();
    // Inisialisasi controller dengan data lama
    _selectedRating = widget.initialData.rating;
    _nameController = TextEditingController(text: widget.initialData.title);
    _descController = TextEditingController(text: widget.initialData.desc);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    super.dispose();
  }
  
  void _handleUpdate() {
    if (_nameController.text.isNotEmpty && _selectedRating > 0) {
      final updatedAccessory = AccessoryData(
        image: widget.initialData.image, // Pertahankan gambar lama
        title: _nameController.text,
        desc: _descController.text.isNotEmpty ? _descController.text : "Tidak ada deskripsi.",
        rating: _selectedRating,
      );
      widget.onUpdate(updatedAccessory); // Kirim data update
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama aksesoris dan rating harus diisi!')),
      );
    }
  }

  // Widget helper untuk Text Field
  Widget _buildTextField({required TextEditingController controller, required String hint, int maxLines = 1}) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey),
        filled: true,
        fillColor: Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Update penilaian", // Judul: Update
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3E4A48),
                    ),
                  ),
                  GestureDetector(
                    onTap: _handleUpdate,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFB47979),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Text(
                        "Simpan", // Teks: Simpan
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // INPUT (sudah terisi data lama)
              _buildTextField(controller: _nameController, hint: "Nama aksesoris.."),
              const SizedBox(height: 16),
              _buildTextField(controller: _descController, hint: "Deskripsi..", maxLines: 4),
              const SizedBox(height: 16),

              // UPLOAD FOTO (Hanya tampilan placeholder)
              const Text(
                "Upload foto disini..",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF3E4A48),
                ),
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: Colors.grey[300]!,
                    width: 1,
                  ),
                  // Menampilkan gambar lama
                  image: DecorationImage(
                    image: AssetImage(widget.initialData.image), 
                    fit: BoxFit.cover,
                  ),
                ),
                // Icon hanya ditampilkan jika tidak ada gambar (opsional, di sini diabaikan agar tetap sederhana)
              ),
              const SizedBox(height: 30),

              // RATING Bintang (sudah terisi rating lama)
              const Center(
                child: Text(
                  "Beri penilaian..",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF3E4A48),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(
                    5,
                    (index) => GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedRating = index + 1;
                        });
                      },
                      child: Icon(
                        Icons.star,
                        color: index < _selectedRating ? Colors.amber : Colors.grey[400],
                        size: 35,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// ... (navButton) ...

//////////////////////////////////////////////////////////////////////
//                       NAV BUTTON (BARU)                        //
//////////////////////////////////////////////////////////////////////

Widget navButton({
  required BuildContext context,
  required String route,
  required IconData icon,
  required String label,
  required bool active,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: 80,
      padding: const EdgeInsets.symmetric(vertical: 6),
      margin: const EdgeInsets.symmetric(horizontal: 15),
      decoration: active
          ? BoxDecoration(
              color: const Color(0xFF3E4A48),
              borderRadius: BorderRadius.circular(100),
            )
          : null,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: active ? Colors.white : Colors.white70, size: 22),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              color: active ? Colors.white : Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    ),
  );
}

//////////////////////////////////////////////////////////////////////
//                       ACCESSORY CARD COMPONENT (DIUBAH)                   //
//////////////////////////////////////////////////////////////////////

Widget accessoryCard({
  required String image,
  required String title,
  required String desc,
  required int rating,
  required Function(BuildContext) onOptionTap, // Tambahkan callback untuk opsi
}) {
  return Container(
    margin: const EdgeInsets.only(bottom: 16),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      boxShadow: const [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 6,
          offset: Offset(0, 3),
        ),
      ],
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start, // Penting untuk penempatan opsi
      children: [
        // Gambar
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.grey[200],
            image: DecorationImage(
              image: AssetImage(image),
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(width: 12),
        // Konten Teks
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(title,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                  // Tombol 3 Titik (Opsi Update/Delete)
                  Builder(
                    builder: (context) {
                      return GestureDetector(
                        onTap: () => onOptionTap(context), // Meneruskan BuildContext card
                        child: const Padding(
                          padding: EdgeInsets.only(left: 8.0, top: 0),
                          child: Icon(Icons.more_vert, color: Colors.grey, size: 24),
                        ),
                      );
                    }
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(desc, style: const TextStyle(fontSize: 13)),
              const SizedBox(height: 6),
              Row(
                children: List.generate(
                  5,
                  (i) => Icon(Icons.star,
                      color: i < rating ? Colors.amber : Colors.grey[400],
                      size: 20),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}