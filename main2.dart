import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// NOUVO KOULE APP LA - BLE MENTHE (MENTHE GREEN)
const Color koulePrensipal = Color(0xFF2D6A4F);
const Color kouleSekonde = Color(0xFF40916C);
const Color kouleAksan = Color(0xFF52B788);

// NON ANTREPRIZ LA
const String nonAntrepriz = 'KAY PWODUI AYITI';
const String sloganAntrepriz = 'Frese natirel, bon gou kreyol'; // PA GEN AKSAN

// MODÈL ITILIZATÈ
class Itilizate {
  final String non;
  final String imel;
  final String fotoUrl;

  Itilizate({
    required this.non,
    required this.imel,
    this.fotoUrl = 'https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg?auto=compress&cs=tinysrgb&w=100&h=100&fit=crop',
  });
}

// AUTH PROVIDER
class AuthProvider extends ChangeNotifier {
  Itilizate? _itilizateAktif;
  bool _loading = false;

  Itilizate? get itilizateAktif => _itilizateAktif;
  bool get loading => _loading;
  bool get estKonekte => _itilizateAktif != null; // Chanje non

  Future<void> konekte(String imel, String modpas) async {
    _loading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 1));
    _itilizateAktif = Itilizate(
      non: 'Jean Creole',
      imel: imel,
    );
    _loading = false;
    notifyListeners();
  }

  void dekonekte() {
    _itilizateAktif = null;
    notifyListeners();
  }
}

// MODÈL PWODUI
class Pwodui {
  final String non;
  final String deskripsyon;
  final String pri;
  final String imelUrl;
  final String detayDeskripsyon;

  Pwodui({
    required this.non,
    required this.deskripsyon,
    required this.pri,
    required this.imelUrl,
    this.detayDeskripsyon = '',
  });
}

// NOUVO NON PWODUI AN KREYÒL
final List<Pwodui> toutPwodui = [
  Pwodui(
    non: 'Mango',
    deskripsyon: 'Mango Jak Popot',
    pri: '2.50€',
    imelUrl: 'https://images.pexels.com/photos/5946605/pexels-photo-5946605.jpeg?auto=compress&cs=tinysrgb&w=400&h=300&fit=crop',
    detayDeskripsyon: 'Mango Jak Popot - dous ak ji, pi bon nan peyi a.',
  ),
  Pwodui(
    non: 'Koko',
    deskripsyon: 'Koko Vet',
    pri: '3.00€',
    imelUrl: 'https://images.pexels.com/photos/5775270/pexels-photo-5775270.jpeg?auto=compress&cs=tinysrgb&w=400&h=300&fit=crop',
    detayDeskripsyon: 'Koko vet fre, dlo koko bon pou lasante.',
  ),
  Pwodui(
    non: 'Bannann',
    deskripsyon: 'Bannann Peze',
    pri: '1.80€',
    imelUrl: 'https://images.pexels.com/photos/5946601/pexels-photo-5946601.jpeg?auto=compress&cs=tinysrgb&w=400&h=300&fit=crop',
    detayDeskripsyon: 'Bannann peze mi, pafe pou fritay.',
  ),
  Pwodui(
    non: 'Zannanna',
    deskripsyon: 'Zannanna Viktorya',
    pri: '4.50€',
    imelUrl: 'https://images.pexels.com/photos/1587292/pexels-photo-1587292.jpeg?auto=compress&cs=tinysrgb&w=400&h=300&fit=crop',
    detayDeskripsyon: 'Zannanna Viktorya, dous ak santi bon.',
  ),
  Pwodui(
    non: 'Gwayav',
    deskripsyon: 'Gwayav Woz',
    pri: '3.20€',
    imelUrl: 'https://images.pexels.com/photos/6270457/pexels-photo-6270457.jpeg?auto=compress&cs=tinysrgb&w=400&h=300&fit=crop',
    detayDeskripsyon: 'Gwayav woz, rich an vitamin C.',
  ),
  Pwodui(
    non: 'Papay',
    deskripsyon: 'Papay Vet',
    pri: '2.90€',
    imelUrl: 'https://images.pexels.com/photos/6243255/pexels-photo-6243255.jpeg?auto=compress&cs=tinysrgb&w=400&h=300&fit=crop',
    detayDeskripsyon: 'Papay vet, kreK, pafe pou salad.',
  ),
  Pwodui(
    non: 'Chadek',
    deskripsyon: 'Chadek Franbouch',
    pri: '3.50€',
    imelUrl: 'https://images.pexels.com/photos/327098/pexels-photo-327098.jpeg?auto=compress&cs=tinysrgb&w=400&h=300&fit=crop',
    detayDeskripsyon: 'Chadek franbouch, gou siwo myel.',
  ),
  Pwodui(
    non: 'Kannari',
    deskripsyon: 'Kannari Miyo',
    pri: '5.00€',
    imelUrl: 'https://images.pexels.com/photos/61127/pexels-photo-61127.jpeg?auto=compress&cs=tinysrgb&w=400&h=300&fit=crop',
    detayDeskripsyon: 'Kannari miyo, chech ak dous.',
  ),
];

// IMAJ KATEGORI
const String fwiKategoriImage = 'https://images.pexels.com/photos/1132047/pexels-photo-1132047.jpeg?auto=compress&cs=tinysrgb&w=400&h=300&fit=crop';
const String legimKategoriImage = 'https://images.pexels.com/photos/842571/pexels-photo-842571.jpeg?auto=compress&cs=tinysrgb&w=400&h=300&fit=crop';
const String episKategoriImage = 'https://images.pexels.com/photos/9609847/pexels-photo-9609847.jpeg?auto=compress&cs=tinysrgb&w=400&h=300&fit=crop';

// PANYE PROVIDER
class PanyeProvider extends ChangeNotifier {
  List<Pwodui> _atikPanye = [];

  List<Pwodui> get atikPanye => _atikPanye;

  void ajouteNanPanye(Pwodui pwodui) {
    _atikPanye.add(pwodui);
    notifyListeners();
  }

  void retireNanPanye(Pwodui pwodui) {
    _atikPanye.remove(pwodui);
    notifyListeners();
  }

  int get kantiteAtik => _atikPanye.length;
  
  void videPanye() {
    _atikPanye.clear();
    notifyListeners();
  }
}

// PROVIDER PRINCIPAL
class AppProvider extends InheritedWidget {
  final PanyeProvider panyeProvider;
  final AuthProvider authProvider;

  const AppProvider({
    Key? key,
    required this.panyeProvider,
    required this.authProvider,
    required Widget child,
  }) : super(key: key, child: child);

  static AppProvider of(BuildContext context) {
    final provider = context.dependOnInheritedWidgetOfExactType<AppProvider>();
    if (provider == null) {
      throw Exception('AppProvider pa jwenn');
    }
    return provider;
  }

  @override
  bool updateShouldNotify(AppProvider oldWidget) {
    return panyeProvider != oldWidget.panyeProvider || 
           authProvider != oldWidget.authProvider;
  }
}

// KONSONMATÈ - PA GEN AKSAN NAN NON KLAS
class KonsomatePanye extends StatelessWidget {
  final Widget Function(BuildContext context, PanyeProvider provider, Widget? child) builder;
  final Widget? child;

  const KonsomatePanye({
    Key? key,
    required this.builder,
    this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = AppProvider.of(context).panyeProvider;
    return AnimatedBuilder(
      animation: provider,
      builder: (context, _) => builder(context, provider, child),
    );
  }
}

class KonsomateAuth extends StatelessWidget {
  final Widget Function(BuildContext context, AuthProvider provider, Widget? child) builder;
  final Widget? child;

  const KonsomateAuth({
    Key? key,
    required this.builder,
    this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = AppProvider.of(context).authProvider;
    return AnimatedBuilder(
      animation: provider,
      builder: (context, _) => builder(context, provider, child),
    );
  }
}

// EKRAN KONEKSYON
class KoneksyonScreen extends StatefulWidget {
  const KoneksyonScreen({Key? key}) : super(key: key);

  @override
  State<KoneksyonScreen> createState() => _KoneksyonScreenState();
}

class _KoneksyonScreenState extends State<KoneksyonScreen> {
  final _imelController = TextEditingController();
  final _modpasController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return KonsomateAuth(
      builder: (context, authProvider, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: koulePrensipal,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            title: const Text(
              'KONEKSYON',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          body: authProvider.loading
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(24.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 40),
                        Container(
                          height: 100,
                          width: 100,
                          decoration: BoxDecoration(
                            color: kouleSekonde.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.shopping_bag,
                            size: 60,
                            color: koulePrensipal,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          nonAntrepriz,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          sloganAntrepriz, // Chanje non
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 48),
                        TextFormField(
                          controller: _imelController,
                          decoration: InputDecoration(
                            labelText: 'Imel',
                            prefixIcon: const Icon(Icons.email),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: koulePrensipal, width: 2),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Tanpri antre imel ou';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _modpasController,
                          obscureText: true,
                          decoration: InputDecoration(
                            labelText: 'Modpas',
                            prefixIcon: const Icon(Icons.lock),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: koulePrensipal, width: 2),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Tanpri antre modpas ou';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: () async {
                            if (_formKey.currentState!.validate()) {
                              await authProvider.konekte(
                                _imelController.text,
                                _modpasController.text,
                              );
                              if (authProvider.estKonekte && mounted) { // Chanje non
                                Navigator.pop(context);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Byenveni ${authProvider.itilizateAktif!.non}!'),
                                    backgroundColor: kouleSekonde,
                                  ),
                                );
                              }
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: koulePrensipal,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'KONEKTE',
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                        ),
                        const SizedBox(height: 16),
                        OutlinedButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Fonksyon enskripsyon ap vini plita')),
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: koulePrensipal,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            side: BorderSide(color: koulePrensipal),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'KREYE KONT',
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }

  @override
  void dispose() {
    _imelController.dispose();
    _modpasController.dispose();
    super.dispose();
  }
}

// DRAWER
class CustomDrawer extends StatelessWidget {
  const CustomDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return KonsomateAuth(
      builder: (context, authProvider, child) {
        final konekte = authProvider.estKonekte; // Chanje non
        final itilizate = authProvider.itilizateAktif;
        
        return Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              Container(
                height: konekte ? 180 : 120,
                color: koulePrensipal,
                child: konekte
                    ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 40,
                            backgroundImage: NetworkImage(itilizate!.fotoUrl),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            itilizate.non,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            itilizate.imel,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      )
                    : Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              nonAntrepriz,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              sloganAntrepriz, // Chanje non
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.9),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
              ),
              ListTile(
                leading: const Icon(Icons.home),
                title: const Text('AKEY'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const AkeyScreen()),
                    (route) => false,
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.list),
                title: const Text('LIS PWODUI'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LisPwoduiScreen()),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.shopping_cart),
                title: const Text('PANYE'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const PanyeScreen()),
                  );
                },
              ),
              const Divider(),
              if (!konekte)
                ListTile(
                  leading: const Icon(Icons.login),
                  title: const Text('KONEKTE'),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const KoneksyonScreen()),
                    );
                  },
                ),
              if (konekte)
                ListTile(
                  leading: const Icon(Icons.logout),
                  title: const Text('DEKONKTE'),
                  onTap: () {
                    authProvider.dekonekte();
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Ou byen dekonekte'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}

// EKRAN AKEY
class AkeyScreen extends StatelessWidget {
  const AkeyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: koulePrensipal,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              nonAntrepriz,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              sloganAntrepriz, // Chanje non
              style: const TextStyle(color: Colors.white70, fontSize: 10),
            ),
          ],
        ),
        actions: [
          KonsomatePanye(
            builder: (context, panyeProvider, child) {
              return Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Center(
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      const Text(
                        'PEYE',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      if (panyeProvider.kantiteAtik > 0)
                        Positioned(
                          right: -8,
                          top: -8,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '${panyeProvider.kantiteAtik}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
      drawer: const CustomDrawer(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  _buildKategoriCard(
                    imelUrl: fwiKategoriImage,
                    etiket: 'FWIT',
                    koule: koulePrensipal,
                  ),
                  const SizedBox(height: 16),
                  _buildKategoriCard(
                    imelUrl: legimKategoriImage,
                    etiket: 'LEGIM',
                    koule: kouleSekonde,
                  ),
                  const SizedBox(height: 16),
                  _buildKategoriCard(
                    imelUrl: episKategoriImage,
                    etiket: 'EPIS',
                    koule: kouleAksan,
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Text(
                'PWODUI POPILE',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            PwoduiGrid(kantite: 4),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNavBar(indexAktif: 0),
      floatingActionButton: KonsomatePanye(
        builder: (context, panyeProvider, child) {
          return Stack(
            clipBehavior: Clip.none,
            children: [
              FloatingActionButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const PanyeScreen()),
                  );
                },
                backgroundColor: koulePrensipal,
                foregroundColor: Colors.white,
                child: const Icon(Icons.shopping_cart),
              ),
              if (panyeProvider.kantiteAtik > 0)
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${panyeProvider.kantiteAtik}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildKategoriCard({
    required String imelUrl,
    required String etiket,
    required Color koule,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Stack(
        children: [
          Image.network(
            imelUrl,
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                height: 180,
                color: koule.withOpacity(0.1),
                child: Center(
                  child: CircularProgressIndicator(color: koule),
                ),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 180,
                color: koule.withOpacity(0.1),
                child: Icon(Icons.broken_image, size: 50, color: koule),
              );
            },
          ),
          Positioned(
            bottom: 10,
            right: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                etiket,
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// EKRAN DETAY PWODUI
class DetayPwoduiScreen extends StatelessWidget {
  final Pwodui pwodui;

  const DetayPwoduiScreen({Key? key, required this.pwodui}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: koulePrensipal,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'DETAY',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          KonsomatePanye(
            builder: (context, panyeProvider, child) {
              return Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Center(
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      const Text(
                        'PEYE',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      if (panyeProvider.kantiteAtik > 0)
                        Positioned(
                          right: -8,
                          top: -8,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '${panyeProvider.kantiteAtik}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              child: Image.network(
                pwodui.imelUrl,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    height: 250,
                    color: koulePrensipal.withOpacity(0.1),
                    child: const Center(
                      child: CircularProgressIndicator(color: koulePrensipal),
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 250,
                    color: koulePrensipal.withOpacity(0.1),
                    child: const Icon(Icons.broken_image, size: 80, color: koulePrensipal),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    pwodui.non,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    pwodui.pri,
                    style: const TextStyle(fontSize: 20, color: koulePrensipal, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'DESKRIPSYON',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    pwodui.detayDeskripsyon,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      final panyeProvider = AppProvider.of(context).panyeProvider;
                      panyeProvider.ajouteNanPanye(pwodui);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${pwodui.non} ajoute nan panye'),
                          backgroundColor: kouleSekonde,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: koulePrensipal,
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text('AJOUTE NAN PANYE', style: TextStyle(fontSize: 16, color: Colors.white)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNavBar(indexAktif: 1),
    );
  }
}

// EKRAN LIS PWODUI
class LisPwoduiScreen extends StatelessWidget {
  const LisPwoduiScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: koulePrensipal,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: const Text(
          'LIS PWODUI',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          KonsomatePanye(
            builder: (context, panyeProvider, child) {
              return Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Center(
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      const Text(
                        'PEYE',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      if (panyeProvider.kantiteAtik > 0)
                        Positioned(
                          right: -8,
                          top: -8,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '${panyeProvider.kantiteAtik}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
      drawer: const CustomDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.7,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: toutPwodui.length,
          itemBuilder: (context, index) {
            final pwodui = toutPwodui[index];
            return _buildPwoduiKat(context, pwodui);
          },
        ),
      ),
      bottomNavigationBar: const BottomNavBar(indexAktif: 2),
    );
  }

  Widget _buildPwoduiKat(BuildContext context, Pwodui pwodui) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetayPwoduiScreen(pwodui: pwodui),
          ),
        );
      },
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
                child: Image.network(
                  pwodui.imelUrl,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      color: koulePrensipal.withOpacity(0.1),
                      child: const Center(
                        child: CircularProgressIndicator(color: koulePrensipal),
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: koulePrensipal.withOpacity(0.1),
                      child: const Icon(Icons.broken_image, size: 40, color: koulePrensipal),
                    );
                  },
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          pwodui.non,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          pwodui.deskripsyon,
                          style: const TextStyle(fontSize: 12, color: Colors.grey),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          pwodui.pri,
                          style: const TextStyle(fontSize: 14, color: koulePrensipal, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        IconButton(
                          icon: Icon(Icons.add_shopping_cart, color: koulePrensipal),
                          iconSize: 20,
                          onPressed: () {
                            AppProvider.of(context).panyeProvider.ajouteNanPanye(pwodui);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${pwodui.non} ajoute nan panye'),
                                backgroundColor: kouleSekonde,
                              ),
                            );
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.favorite_border, color: Colors.red),
                          iconSize: 20,
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Ajoute nan favori'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// EKRAN PANYE
class PanyeScreen extends StatelessWidget {
  const PanyeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: koulePrensipal,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: const Text(
          'PANYE',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          KonsomatePanye(
            builder: (context, panyeProvider, child) {
              return Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Center(
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      const Text(
                        'PEYE',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      if (panyeProvider.kantiteAtik > 0)
                        Positioned(
                          right: -8,
                          top: -8,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '${panyeProvider.kantiteAtik}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
      drawer: const CustomDrawer(),
      body: KonsomatePanye(
        builder: (context, panyeProvider, child) {
          final atikPanye = panyeProvider.atikPanye;
          
          if (atikPanye.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.shopping_cart, size: 80, color: Colors.grey),
                  const SizedBox(height: 16),
                  const Text('Panye vid', style: TextStyle(fontSize: 18, color: Colors.grey)),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const LisPwoduiScreen()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: koulePrensipal,
                    ),
                    child: const Text('AL ACHTE'),
                  ),
                ],
              ),
            );
          }
          
          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: atikPanye.length,
                  itemBuilder: (context, index) {
                    final pwodui = atikPanye[index];
                    return ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          pwodui.imelUrl,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Container(
                              width: 50,
                              height: 50,
                              color: koulePrensipal.withOpacity(0.1),
                              child: const Center(
                                child: CircularProgressIndicator(color: koulePrensipal),
                              ),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 50,
                              height: 50,
                              color: koulePrensipal.withOpacity(0.1),
                              child: const Icon(Icons.broken_image, size: 30, color: koulePrensipal),
                            );
                          },
                        ),
                      ),
                      title: Text(pwodui.non),
                      subtitle: Text(pwodui.pri),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          panyeProvider.retireNanPanye(pwodui);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${pwodui.non} retire nan panye'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      blurRadius: 10,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'TOTAL:',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          _kalkileTotal(atikPanye),
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: koulePrensipal),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Peyman an reyisi! Mesi poul achte nan Kay Pwodui Ayiti'),
                            backgroundColor: Colors.green,
                          ),
                        );
                        panyeProvider.videPanye();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        minimumSize: const Size(double.infinity, 50),
                      ),
                      child: const Text('PEYE KONMANDE', style: TextStyle(fontSize: 16, color: Colors.white)),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: const BottomNavBar(indexAktif: 1),
    );
  }

  String _kalkileTotal(List<Pwodui> atik) {
    double total = 0.0;
    for (var atik in atik) {
      final pri = double.tryParse(atik.pri.replaceAll('€', '').replaceAll(',', '.'));
      if (pri != null) {
        total += pri;
      }
    }
    return '${total.toStringAsFixed(2)}€';
  }
}

// PWODUI GRID
class PwoduiGrid extends StatelessWidget {
  final int kantite;

  const PwoduiGrid({Key? key, required this.kantite}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(8.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: kantite,
      itemBuilder: (context, index) {
        final pwodui = toutPwodui[index];
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetayPwoduiScreen(pwodui: pwodui),
              ),
            );
          },
          child: Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12),
                    ),
                    child: Image.network(
                      pwodui.imelUrl,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          color: koulePrensipal.withOpacity(0.1),
                          child: const Center(
                            child: CircularProgressIndicator(color: koulePrensipal),
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: koulePrensipal.withOpacity(0.1),
                          child: const Icon(Icons.broken_image, size: 40, color: koulePrensipal),
                        );
                      },
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          pwodui.non,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          pwodui.deskripsyon,
                          style: const TextStyle(fontSize: 11, color: Colors.grey),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          pwodui.pri,
                          style: const TextStyle(fontSize: 13, color: koulePrensipal, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// BAR NAVIGASYON
class BottomNavBar extends StatelessWidget {
  final int indexAktif;

  const BottomNavBar({Key? key, required this.indexAktif}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: indexAktif,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: koulePrensipal,
      unselectedItemColor: Colors.grey,
      onTap: (index) {
        if (index == 0) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const AkeyScreen()),
            (route) => false,
          );
        } else if (index == 1) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PanyeScreen()),
          );
        } else if (index == 2) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const LisPwoduiScreen()),
          );
        }
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'AKEY'),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'PANYE'),
        BottomNavigationBarItem(icon: Icon(Icons.list), label: 'LIS PWODUI'),
      ],
    );
  }
}

// APPLIKASYON PRENSIPAL
class MyApp extends StatelessWidget {
  final PanyeProvider panyeProvider = PanyeProvider();
  final AuthProvider authProvider = AuthProvider();

  MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppProvider(
      panyeProvider: panyeProvider,
      authProvider: authProvider,
      child: MaterialApp(
        title: nonAntrepriz,
        theme: ThemeData(
          primarySwatch: Colors.green,
          scaffoldBackgroundColor: Colors.white,
          colorScheme: ColorScheme.fromSwatch(
            primarySwatch: Colors.green,
          ).copyWith(
            primary: koulePrensipal,
            secondary: kouleSekonde,
          ),
        ),
        home: const AkeyScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}