import 'package:flutter/material.dart';
import 'dart:math';

// ==========================================
// 1. CONFIGURACIÓN Y DATOS MOCK (DUMMY)
// ==========================================

/// Colores de la Marca definidos en el Brief
class AppColors {
  static const Color primary = Color(0xFFE65100); // Naranja Ladrillo
  static const Color secondary = Color(0xFF2E7D32); // Verde Ingreso
  static const Color background = Color(0xFFFFF8E1); // Crema Fondo
  static const Color textDark = Color(0xFF37474F); // Gris Texto
  static const Color white = Colors.white;
}

/// Modelo de datos para un Servicio
class ServiceModel {
  String id;
  String title;
  String providerName;
  String description;
  double price;
  double rating;
  int reviews;
  String category;
  double distance; // En km
  String imageUrl; // URL simulada o asset

  ServiceModel({
    required this.id,
    required this.title,
    required this.providerName,
    required this.description,
    required this.price,
    required this.rating,
    required this.reviews,
    required this.category,
    required this.distance,
    this.imageUrl = 'https://via.placeholder.com/150',
  });
}

/// Datos iniciales falsos para simular la DB
class MockData {
  static final List<ServiceModel> services = [
    ServiceModel(
      id: '1',
      title: 'Taxi Seguro a La Vega',
      providerName: 'Don Pedro',
      description: 'Transporte en camioneta 4x4. Salgo del parque principal. Aire acondicionado y espacio para maletas.',
      price: 15000,
      rating: 4.8,
      reviews: 120,
      category: 'Transporte',
      distance: 0.2,
    ),
    ServiceModel(
      id: '2',
      title: 'Almuerzos Caseros',
      providerName: 'Sra. Gloria',
      description: 'Sopa, seco y jugo. Sabor de hogar. Disponible de 12pm a 2pm.',
      price: 12000,
      rating: 5.0,
      reviews: 45,
      category: 'Comida',
      distance: 0.1,
    ),
    ServiceModel(
      id: '3',
      title: 'Arreglo de Chapas',
      providerName: 'Carlos El Cerrajero',
      description: 'Apertura de puertas y cambio de guardas. Servicio 24/7 en el barrio.',
      price: 25000,
      rating: 4.5,
      reviews: 12,
      category: 'Hogar',
      distance: 0.5,
    ),
    ServiceModel(
      id: '4',
      title: 'Clases de Matemáticas',
      providerName: 'Esteban (Estudiante)',
      description: 'Ayudo a niños de primaria y bachillerato. Voy a domicilio.',
      price: 20000,
      rating: 4.9,
      reviews: 8,
      category: 'Educación',
      distance: 1.2,
    ),
  ];

  static void addService(ServiceModel service) {
    services.insert(0, service); // Agregar al principio
  }
}

// ==========================================
// 2. PUNTO DE ENTRADA (MAIN)
// ==========================================

void main() {
  runApp(const MiVecinoHaceApp());
}

class MiVecinoHaceApp extends StatelessWidget {
  const MiVecinoHaceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MiVecinoHace',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          background: AppColors.background,
        ),
        scaffoldBackgroundColor: const Color(0xFFFAFAFA),
        fontFamily: 'Roboto', // Asegúrate de tener la fuente o usa la por defecto
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: AppColors.textDark),
          titleTextStyle: TextStyle(
            color: AppColors.textDark,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

// ==========================================
// 3. PANTALLA DE LOGIN
// ==========================================

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Isotipo Simulado
              Container(
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                    bottomLeft: Radius.circular(40),
                  ),
                ),
                child: const Icon(Icons.handshake, color: Colors.white, size: 40),
              ),
              const SizedBox(height: 20),
              const Text(
                "MiVecinoHace",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  color: AppColors.primary,
                ),
              ),
              const Text(
                "Conecta. Confía. Resuelve.",
                style: TextStyle(color: AppColors.textDark, fontSize: 16),
              ),
              const SizedBox(height: 50),
              // Formulario Dummy
              TextField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: "Número de Celular",
                  prefixIcon: const Icon(Icons.phone),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    // Navegación a la App Principal
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const MainAppScaffold()),
                    );
                  },
                  child: const Text("INGRESAR", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 20),
              const Text("¿No tienes cuenta? Regístrate aquí", style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// 4. SCAFFOLD PRINCIPAL (Navegación)
// ==========================================

class MainAppScaffold extends StatefulWidget {
  const MainAppScaffold({super.key});

  @override
  State<MainAppScaffold> createState() => _MainAppScaffoldState();
}

class _MainAppScaffoldState extends State<MainAppScaffold> {
  int _selectedIndex = 0;
  bool _isProviderMode = false; // Estado Global: ¿Soy Cliente o Vecino Proveedor?

  // Vistas disponibles
  late List<Widget> _clientPages;
  late List<Widget> _providerPages;

  @override
  void initState() {
    super.initState();
    _clientPages = [
      const ClientHomeView(), // Buscar Servicios
      const ClientActivityView(), // Mis solicitudes
      const ProfileView(), // Perfil
    ];
  }

  // Función para cambiar de modo (Switch)
  void _toggleMode(bool value) {
    setState(() {
      _isProviderMode = value;
      _selectedIndex = 0; // Resetear tab al cambiar
    });

    // Feedback visual
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(value ? "Modo Vecino Activado 👷" : "Modo Cliente Activado 🔍"),
        backgroundColor: value ? AppColors.secondary : AppColors.primary,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App Bar Dinámico
      appBar: AppBar(
        title: Row(
          children: [
            Icon(_isProviderMode ? Icons.build_circle : Icons.location_on,
                color: _isProviderMode ? AppColors.secondary : AppColors.primary),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_isProviderMode ? "Panel de Vecino" : "Bogotá, Chapinero", style: const TextStyle(fontSize: 16)),
                if (!_isProviderMode)
                  const Text("Radio: 1km", style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal, color: Colors.grey)),
              ],
            ),
          ],
        ),
        actions: [
          // Switch de Modo
          Row(
            children: [
              Text(_isProviderMode ? "Soy Vecino" : "Soy Cliente",
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: _isProviderMode ? AppColors.secondary : AppColors.primary)),
              Switch(
                value: _isProviderMode,
                activeColor: AppColors.secondary,
                onChanged: _toggleMode,
              ),
            ],
          ),
          const SizedBox(width: 10),
        ],
      ),

      // Cuerpo condicional según el modo
      body: _isProviderMode
          ? const ProviderDashboardView() // Vista única para proveedor en este demo
          : _clientPages[_selectedIndex],

      // Bottom Nav solo visible en modo cliente para este demo
      bottomNavigationBar: _isProviderMode
          ? null
          : BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: AppColors.primary,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Explorar"),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: "Actividad"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Perfil"),
        ],
      ),

      // Botón flotante para crear servicio (Solo modo proveedor)
      floatingActionButton: _isProviderMode
          ? FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (c) => const CreateServiceScreen()));
        },
        backgroundColor: AppColors.secondary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text("Crear Servicio", style: TextStyle(color: Colors.white)),
      )
          : null,
    );
  }
}

// ==========================================
// 5. VISTA CLIENTE: HOME (Explorar)
// ==========================================

class ClientHomeView extends StatefulWidget {
  const ClientHomeView({super.key});

  @override
  State<ClientHomeView> createState() => _ClientHomeViewState();
}

class _ClientHomeViewState extends State<ClientHomeView> {
  String _searchQuery = "";

  @override
  Widget build(BuildContext context) {
    // Filtrado simple
    final displayList = MockData.services.where((s) {
      return s.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          s.category.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    return Column(
      children: [
        // 1. Barra de Búsqueda y Tags
        Container(
          padding: const EdgeInsets.all(16),
          color: Colors.white,
          child: Column(
            children: [
              TextField(
                onChanged: (val) => setState(() => _searchQuery = val),
                decoration: InputDecoration(
                  hintText: "¿Qué necesitas hoy? (ej. Taxi, Lavar ropa)",
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  suffixIcon: const Icon(Icons.mic, color: AppColors.primary),
                  filled: true,
                  fillColor: Colors.grey[100],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                ),
              ),
              const SizedBox(height: 12),
              // Categorías Rápidas
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildCategoryChip("Todo", true),
                    _buildCategoryChip("Transporte", false),
                    _buildCategoryChip("Comida", false),
                    _buildCategoryChip("Hogar", false),
                    _buildCategoryChip("Mascotas", false),
                  ],
                ),
              )
            ],
          ),
        ),

        // 2. Lista de Resultados
        Expanded(
          child: displayList.isEmpty
              ? _buildEmptyState()
              : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: displayList.length,
            itemBuilder: (context, index) {
              return ServiceCard(service: displayList[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryChip(String label, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: Chip(
        label: Text(label),
        backgroundColor: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.white,
        labelStyle: TextStyle(
          color: isSelected ? AppColors.primary : Colors.grey[700],
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
        side: BorderSide(color: isSelected ? AppColors.primary : Colors.grey[300]!),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.search_off, size: 60, color: Colors.grey),
          SizedBox(height: 10),
          Text("No encontramos servicios cercanos", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}

// Componente: Tarjeta de Servicio
class ServiceCard extends StatelessWidget {
  final ServiceModel service;

  const ServiceCard({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (c) => ServiceDetailScreen(service: service)));
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header con Imagen (Simulada con color) e Icono
            Container(
              height: 100,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Stack(
                children: [
                  Center(child: Icon(Icons.image, size: 50, color: Colors.grey[400])),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.star, size: 14, color: Colors.amber),
                          Text(" ${service.rating}", style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.secondary,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "\$${service.price.toStringAsFixed(0)}",
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                    ),
                  )
                ],
              ),
            ),
            // Contenido
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(service.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.person, size: 14, color: Colors.grey),
                      Text(" ${service.providerName}", style: const TextStyle(fontSize: 12, color: Colors.grey)),
                      const Spacer(),
                      Icon(Icons.location_on, size: 14, color: AppColors.primary),
                      Text(" a ${service.distance} km", style: const TextStyle(fontSize: 12, color: AppColors.primary)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    service.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 6. DETALLE DEL SERVICIO (Booking)
// ==========================================

class ServiceDetailScreen extends StatelessWidget {
  final ServiceModel service;

  const ServiceDetailScreen({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200.0,
            pinned: true,
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(service.title, style: const TextStyle(fontSize: 16)),
              background: Container(
                color: Colors.grey[300],
                child: const Center(child: Icon(Icons.store, size: 80, color: Colors.white)),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Encabezado
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Chip(
                        label: Text(service.category),
                        backgroundColor: AppColors.primary.withOpacity(0.1),
                        labelStyle: const TextStyle(color: AppColors.primary),
                      ),
                      Text(
                        "\$${service.price.toStringAsFixed(0)}",
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.secondary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Información del Vecino
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey[200]!),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(backgroundColor: Colors.grey, child: Icon(Icons.person, color: Colors.white)),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(service.providerName, style: const TextStyle(fontWeight: FontWeight.bold)),
                            Text("Miembro verificado • ${service.rating} ★", style: const TextStyle(fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                        const Spacer(),
                        IconButton(icon: const Icon(Icons.qr_code), onPressed: (){}),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Descripción
                  const Text("Descripción", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 8),
                  Text(service.description, style: TextStyle(color: Colors.grey[700], height: 1.5)),

                  const SizedBox(height: 30),
                  // Mapa Simulado
                  Container(
                    height: 150,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.map, color: Colors.blue),
                          Text("Ubicación Aproximada del Vecino"),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 80), // Espacio para el botón flotante
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: const Offset(0,-5))],
        ),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.chat_bubble_outline),
                label: const Text("Chat"),
                style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 15)),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              flex: 2,
              child: ElevatedButton.icon(
                onPressed: () {
                  // Simular Contratación
                  showDialog(context: context, builder: (c) => AlertDialog(
                    title: const Text("¡Servicio Solicitado!"),
                    content: const Text("El vecino ha recibido tu solicitud. Te contactará pronto."),
                    actions: [TextButton(onPressed: () => Navigator.pop(c), child: const Text("OK"))],
                  ));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                icon: const Icon(Icons.check_circle_outline),
                label: const Text("SOLICITAR AHORA"),
              ),
            )
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 7. VISTA PROVEEDOR: DASHBOARD
// ==========================================

class ProviderDashboardView extends StatelessWidget {
  const ProviderDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    // Simulamos que el usuario logueado es dueño de los 2 primeros servicios
    final myServices = MockData.services.sublist(0, 2);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [

        const Text("Mis Tarjetas de Servicio", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),

        // Lista de mis servicios activos
        ...myServices.map((s) => Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            leading: CircleAvatar(backgroundColor: AppColors.primary.withOpacity(0.2), child: const Icon(Icons.work, color: AppColors.primary)),
            title: Text(s.title, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text("${s.reviews} reseñas • \$${s.price.toInt()}"),
            trailing: Switch(value: true, activeColor: AppColors.secondary, onChanged: (v){}),
          ),
        )).toList(),

        // Banner de crear nuevo
        GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (c) => const CreateServiceScreen()));
          },
          child: Container(
            margin: const EdgeInsets.only(top: 10),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[400]!, style: BorderStyle.solid),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.add, color: Colors.grey),
                Text(" Crear Nueva Tarjeta de Servicio", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget _buildStat(String label, String val) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(val, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }
}

// ==========================================
// 8. CREAR SERVICIO (Formulario)
// ==========================================

class CreateServiceScreen extends StatefulWidget {
  const CreateServiceScreen({super.key});

  @override
  State<CreateServiceScreen> createState() => _CreateServiceScreenState();
}

class _CreateServiceScreenState extends State<CreateServiceScreen> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _priceController = TextEditingController();

  void _saveService() {
    if (_titleController.text.isEmpty) return;

    // Crear nuevo servicio y agregarlo a la lista Mock
    final newService = ServiceModel(
      id: Random().nextInt(1000).toString(),
      title: _titleController.text,
      providerName: "Yo (Usuario)",
      description: _descController.text,
      price: double.tryParse(_priceController.text) ?? 0,
      rating: 5.0, // Nuevo empieza con 5
      reviews: 0,
      category: "Varios",
      distance: 0.0,
    );

    MockData.addService(newService);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("¡Servicio Publicado con Éxito!")),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nueva Tarjeta")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("Describe lo que ofreces a tus vecinos", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),

            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: "Título (ej. Paseo Perros)", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _descController,
              maxLines: 3,
              decoration: const InputDecoration(labelText: "Descripción detallada", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _priceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                  labelText: "Precio base (Opcional)",
                  prefixText: "\$ ",
                  border: OutlineInputBorder()
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _saveService,
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white),
                child: const Text("PUBLICAR SERVICIO"),
              ),
            )
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 9. OTRAS VISTAS (Actividad y Perfil)
// ==========================================

class ClientActivityView extends StatelessWidget {
  const ClientActivityView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.history, size: 50, color: Colors.grey),
          SizedBox(height: 10),
          Text("Aún no has solicitado servicios"),
        ],
      ),
    );
  }
}

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
        const SizedBox(height: 10),
        const Center(child: Text("Juan Vecino", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
        const Center(child: Text("+57 300 123 4567", style: TextStyle(color: Colors.grey))),
        const SizedBox(height: 30),

        const ListTile(leading: Icon(Icons.security), title: Text("Verificar Identidad (Cédula)"), trailing: Icon(Icons.check_circle, color: Colors.green)),
        const Divider(),
        const ListTile(leading: Icon(Icons.help), title: Text("Ayuda y Soporte")),
        const ListTile(leading: Icon(Icons.logout, color: Colors.red), title: Text("Cerrar Sesión", style: TextStyle(color: Colors.red))),
      ],
    );
  }
}