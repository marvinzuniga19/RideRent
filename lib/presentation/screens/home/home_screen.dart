import 'package:flutter/material.dart';
import '../../../data/models/vehicle.dart';
import '../../../core/constants/enums.dart';
import '../../../core/theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  VehicleType? _selectedType;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RideRent'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Buscar vehículo...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _FilterChip(
                  label: 'Todos',
                  icon: Icons.directions_car,
                  isSelected: _selectedType == null,
                  onTap: () => setState(() => _selectedType = null),
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: 'Autos',
                  icon: Icons.directions_car,
                  isSelected: _selectedType == VehicleType.car,
                  onTap: () => setState(() => _selectedType = VehicleType.car),
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: 'Motos',
                  icon: Icons.two_wheeler,
                  isSelected: _selectedType == VehicleType.motorcycle,
                  onTap: () =>
                      setState(() => _selectedType = VehicleType.motorcycle),
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: 'Scooters',
                  icon: Icons.electric_scooter,
                  isSelected: _selectedType == VehicleType.scooter,
                  onTap: () =>
                      setState(() => _selectedType = VehicleType.scooter),
                ),
              ],
            ),
          ),
          Expanded(child: _buildVehicleList()),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.directions_car_outlined),
            label: 'Mis Autos',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_outlined),
            label: 'Mensajes',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }

  Widget _buildVehicleList() {
    final vehicles = _getVehicles();

    if (vehicles.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.directions_car_outlined,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'No hay vehículos disponibles',
              style: TextStyle(color: Colors.grey[600], fontSize: 16),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: vehicles.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: VehicleCard(vehicle: vehicles[index]),
        );
      },
    );
  }

  List<Vehicle> _getVehicles() {
    return [
      Vehicle(
        id: '1',
        ownerId: 'owner1',
        title: 'Toyota Corolla 2024',
        description: 'Toyota Corolla en excelente estado, ideal para ciudad',
        type: VehicleType.car,
        brand: 'Toyota',
        model: 'Corolla',
        year: 2024,
        imageUrls: ['https://picsum.photos/400/300?random=1'],
        pricePerDay: 45.00,
        location: 'Bogotá, Colombia',
        latitude: 4.7110,
        longitude: -74.0721,
        createdAt: DateTime.now(),
        rating: 4.8,
        reviewCount: 12,
      ),
      Vehicle(
        id: '2',
        ownerId: 'owner2',
        title: 'Yamaha MT-07',
        description: 'Motocicleta sport perfecta para aventuras',
        type: VehicleType.motorcycle,
        brand: 'Yamaha',
        model: 'MT-07',
        year: 2023,
        imageUrls: ['https://picsum.photos/400/300?random=2'],
        pricePerDay: 35.00,
        location: 'Medellín, Colombia',
        latitude: 6.2476,
        longitude: -75.5658,
        createdAt: DateTime.now(),
        rating: 4.9,
        reviewCount: 8,
      ),
      Vehicle(
        id: '3',
        ownerId: 'owner3',
        title: 'Xiaomi Mi Electric Scooter',
        description: 'Scooter eléctrico compacto y ecológico',
        type: VehicleType.scooter,
        brand: 'Xiaomi',
        model: 'Mi Electric Scooter',
        year: 2024,
        imageUrls: ['https://picsum.photos/400/300?random=3'],
        pricePerDay: 15.00,
        location: 'Cali, Colombia',
        latitude: 3.4516,
        longitude: -76.5320,
        createdAt: DateTime.now(),
        rating: 4.5,
        reviewCount: 20,
      ),
      Vehicle(
        id: '4',
        ownerId: 'owner1',
        title: 'Honda Civic 2023',
        description: 'Sedán confiable y eficiente en combustible',
        type: VehicleType.car,
        brand: 'Honda',
        model: 'Civic',
        year: 2023,
        imageUrls: ['https://picsum.photos/400/300?random=4'],
        pricePerDay: 40.00,
        location: 'Bogotá, Colombia',
        latitude: 4.7110,
        longitude: -74.0721,
        createdAt: DateTime.now(),
        rating: 4.7,
        reviewCount: 15,
      ),
    ];
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey[300]!,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? Colors.white : Colors.grey[600],
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class VehicleCard extends StatelessWidget {
  final Vehicle vehicle;

  const VehicleCard({super.key, required this.vehicle});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {},
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 16 / 10,
              child: Container(
                color: Colors.grey[200],
                child: Image.network(
                  vehicle.imageUrls.first,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Center(
                    child: Icon(
                      _getVehicleIcon(vehicle.type),
                      size: 48,
                      color: Colors.grey[400],
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          vehicle.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star, size: 16, color: Colors.amber),
                          const SizedBox(width: 4),
                          Text(
                            vehicle.rating.toStringAsFixed(1),
                            style: const TextStyle(fontWeight: FontWeight.w500),
                          ),
                          Text(
                            ' (${vehicle.reviewCount})',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 14,
                        color: Colors.grey[600],
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          vehicle.location,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 13,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _buildTag(vehicle.type.name.toUpperCase()),
                      const SizedBox(width: 8),
                      _buildTag('${vehicle.year}'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text:
                                  '\$${vehicle.pricePerDay.toStringAsFixed(0)}',
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            const TextSpan(
                              text: ' / día',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                        ),
                        child: const Text('Rentar'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 12, color: Colors.grey[700]),
      ),
    );
  }

  IconData _getVehicleIcon(VehicleType type) {
    switch (type) {
      case VehicleType.car:
        return Icons.directions_car;
      case VehicleType.motorcycle:
        return Icons.two_wheeler;
      case VehicleType.scooter:
        return Icons.electric_scooter;
    }
  }
}
