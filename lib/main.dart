import 'package:flutter/material.dart';

void main() {
  runApp(const ProfilDosenApp());
}

class ProfilDosenApp extends StatelessWidget {
  const ProfilDosenApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profil Dosen',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[50],
        useMaterial3: true,
      ),
      home: const DaftarDosenPage(),
    );
  }
}

// Model Dosen
class Dosen {
  final String nama;
  final String nip;
  final String email;
  final String bidangKeahlian;
  final String pendidikan;
  final String foto;
  final String alamat;
  final String noTelepon;

  Dosen({
    required this.nama,
    required this.nip,
    required this.email,
    required this.bidangKeahlian,
    required this.pendidikan,
    required this.foto,
    required this.alamat,
    required this.noTelepon,
  });
}

// Halaman 1: Daftar Dosen dengan Pencarian
class DaftarDosenPage extends StatefulWidget {
  const DaftarDosenPage({Key? key}) : super(key: key);

  @override
  State<DaftarDosenPage> createState() => _DaftarDosenPageState();
}

class _DaftarDosenPageState extends State<DaftarDosenPage> {
  final TextEditingController _searchController = TextEditingController();
  List<Dosen> _filteredDosen = [];

  // Data dummy dosen
  final List<Dosen> _allDosen = [
    Dosen(
      nama: 'Dr. Ahmad Nasukha, S.Hum, M.S.I',
      nip: '198501012010121001',
      email: 'Ahmad.Nasukha@uinjambi.ac.id',
      bidangKeahlian: 'Artificial Intelligence & Machine Learning',
      pendidikan: 'S3 Ilmu Komputer - ITB',
      foto: 'https://ui-avatars.com/api/?name=Ahmad+Nasukha&size=200&background=0D47A1&color=fff',
      alamat: 'Jl. Pendidikan No. 123, Jambi',
      noTelepon: '+62 812-3456-7890',
    ),
    Dosen(
      nama: 'Efitra, M.Kom',
      nip: '197803152005012002',
      email: 'Efitra@uinjambi.ac.id',
      bidangKeahlian: 'Mobile Application Development',
      pendidikan: 'S3 Teknik Informatika - UI',
      foto: 'https://ui-avatars.com/api/?name=Efitra&size=200&background=C62828&color=fff',
      alamat: 'Jl. Merdeka No. 45, Jambi',
      noTelepon: '+62 813-9876-5432',
    ),
    Dosen(
      nama: 'Nadia Arista Handayani, M.Pd',
      nip: '199002202015031003',
      email: 'Nadia.Arista.Handayani@uinjambi.ac.id',
      bidangKeahlian: 'Cybersecurity & Network',
      pendidikan: 'S3 Computer Science - NUS Singapore',
      foto: 'https://ui-avatars.com/api/?name=Nadia+Arista&size=200&background=2E7D32&color=fff',
      alamat: 'Jl. Teknologi No. 88, Jambi',
      noTelepon: '+62 821-5555-6666',
    ),
    Dosen(
      nama: 'Dila Nurlaila, M.Kom',
      nip: '199205102018032004',
      email: 'Dila.Nurlaila@uinjambi.ac.id',
      bidangKeahlian: 'Database & Big Data',
      pendidikan: 'S2 Ilmu Komputer - UGM',
      foto: 'https://ui-avatars.com/api/?name=Dila+Nurlaila&size=200&background=F57C00&color=fff',
      alamat: 'Jl. Database Raya No. 21, Jambi',
      noTelepon: '+62 822-7777-8888',
    ),
    Dosen(
      nama: 'Hery Afriady, SE, S.Kom, M.SI',
      nip: '198208252008121005',
      email: 'Hery.Afriady@uinjambi.ac.id',
      bidangKeahlian: 'Internet of Things & Embedded Systems',
      pendidikan: 'S3 Electrical Engineering - TU Delft',
      foto: 'https://ui-avatars.com/api/?name=Hery+Afriady&size=200&background=6A1B9A&color=fff',
      alamat: 'Jl. IoT Street No. 99, Jambi',
      noTelepon: '+62 823-4444-3333',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _filteredDosen = _allDosen;
    _searchController.addListener(_filterDosen);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterDosen() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredDosen = _allDosen;
      } else {
        _filteredDosen = _allDosen.where((dosen) {
          return dosen.nama.toLowerCase().contains(query);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Daftar Dosen',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue[700],
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Cari nama dosen...',
                  hintStyle: TextStyle(color: Colors.grey[400]),
                  prefixIcon: Icon(Icons.search, color: Colors.blue[700]),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.clear, color: Colors.grey),
                    onPressed: () {
                      _searchController.clear();
                    },
                  )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                ),
              ),
            ),
          ),

          // Hasil pencarian
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Text(
                  'Ditemukan ${_filteredDosen.length} dosen',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          // List Dosen
          Expanded(
            child: _filteredDosen.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.search_off,
                    size: 80,
                    color: Colors.grey[300],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Tidak ada dosen ditemukan',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Coba kata kunci lain',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[400],
                    ),
                  ),
                ],
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              itemCount: _filteredDosen.length,
              itemBuilder: (context, index) {
                final dosen = _filteredDosen[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailDosenPage(dosen: dosen),
                          ),
                        );
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            // Foto Dosen
                            Hero(
                              tag: 'foto-${dosen.nip}',
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 8,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: CircleAvatar(
                                  radius: 36,
                                  backgroundImage: NetworkImage(dosen.foto),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            // Informasi Dosen
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    dosen.nama,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.badge,
                                        size: 14,
                                        color: Colors.grey[500],
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        dosen.nip,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.blue[50]!,
                                          Colors.blue[100]!,
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      dosen.bidangKeahlian,
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: Colors.blue[900],
                                        fontWeight: FontWeight.w600,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.grey[400],
                              size: 18,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Halaman 2: Detail Dosen
class DetailDosenPage extends StatelessWidget {
  final Dosen dosen;

  const DetailDosenPage({Key? key, required this.dosen}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar dengan foto
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            elevation: 0,
            backgroundColor: Colors.blue[700],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.blue[800]!,
                          Colors.blue[600]!,
                        ],
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.3),
                        ],
                      ),
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 50),
                      Hero(
                        tag: 'foto-${dosen.nip}',
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.3),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: CircleAvatar(
                            radius: 65,
                            backgroundColor: Colors.white,
                            child: CircleAvatar(
                              radius: 60,
                              backgroundImage: NetworkImage(dosen.foto),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Text(
                          dosen.nama,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'NIP: ${dosen.nip}',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // Konten detail
          SliverToBoxAdapter(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[50],
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoCard(
                      icon: Icons.school_rounded,
                      title: 'Bidang Keahlian',
                      content: dosen.bidangKeahlian,
                      color: Colors.blue,
                    ),
                    const SizedBox(height: 14),
                    _buildInfoCard(
                      icon: Icons.workspace_premium_rounded,
                      title: 'Pendidikan',
                      content: dosen.pendidikan,
                      color: Colors.green,
                    ),
                    const SizedBox(height: 14),
                    _buildInfoCard(
                      icon: Icons.email_rounded,
                      title: 'Email',
                      content: dosen.email,
                      color: Colors.orange,
                    ),
                    const SizedBox(height: 14),
                    _buildInfoCard(
                      icon: Icons.phone_rounded,
                      title: 'No. Telepon',
                      content: dosen.noTelepon,
                      color: Colors.purple,
                    ),
                    const SizedBox(height: 14),
                    _buildInfoCard(
                      icon: Icons.location_on_rounded,
                      title: 'Alamat',
                      content: dosen.alamat,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String content,
    required Color color,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    color.withOpacity(0.1),
                    color.withOpacity(0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: color,
                size: 26,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    content,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}