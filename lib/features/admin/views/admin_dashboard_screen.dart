import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_theme.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.of(context).pushReplacementNamed('/login');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Section
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    theme.colorScheme.primary,
                    theme.colorScheme.primary.withValues(alpha: 0.8),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome back, Admin!',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Here\'s what\'s happening in your restaurant today.',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.restaurant,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Stats Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                _buildStatCard(
                  title: 'Total Orders',
                  value: '1,234',
                  change: '+12.5%',
                  icon: Icons.shopping_bag_outlined,
                  color: const Color(0xFF6366F1),
                  theme: theme,
                ),
                _buildStatCard(
                  title: 'Revenue',
                  value: '\$23,456',
                  change: '+8.2%',
                  icon: Icons.attach_money_outlined,
                  color: const Color(0xFF10B981),
                  theme: theme,
                ),
                _buildStatCard(
                  title: 'Active Tables',
                  value: '24',
                  change: '+3',
                  icon: Icons.table_restaurant_outlined,
                  color: const Color(0xFFF59E0B),
                  theme: theme,
                ),
                _buildStatCard(
                  title: 'Customer Rating',
                  value: '4.8',
                  change: '+0.2',
                  icon: Icons.star_outline,
                  color: const Color(0xFFEC4899),
                  theme: theme,
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Charts Section
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Revenue Overview',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 200,
                      child: SfCartesianChart(
                        primaryXAxis: CategoryAxis(
                          labelStyle: TextStyle(color: AppTheme.textSecondary),
                        ),
                        primaryYAxis: NumericAxis(
                          labelStyle: TextStyle(color: AppTheme.textSecondary),
                          numberFormat: NumberFormat.currency(
                            symbol: '\$',
                            decimalDigits: 0,
                          ),
                        ),
                        series: <CartesianSeries<dynamic, dynamic>>[
                          LineSeries<SalesData, String>(
                            dataSource: [
                              SalesData('Mon', 4200),
                              SalesData('Tue', 5200),
                              SalesData('Wed', 3800),
                              SalesData('Thu', 6100),
                              SalesData('Fri', 8900),
                              SalesData('Sat', 9500),
                              SalesData('Sun', 7200),
                            ],
                            xValueMapper: (SalesData sales, _) => sales.day,
                            yValueMapper: (SalesData sales, _) => sales.amount,
                            color: theme.colorScheme.primary,
                            width: 3,
                            markerSettings: const MarkerSettings(
                              isVisible: true,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Quick Actions
            Text(
              'Quick Actions',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildActionButton(
                    icon: Icons.restaurant_menu_outlined,
                    label: 'Menu',
                    onTap: () => Navigator.pushNamed(context, '/menu'),
                    theme: theme,
                  ),
                  const SizedBox(width: 12),
                  _buildActionButton(
                    icon: Icons.shopping_cart_outlined,
                    label: 'Cart',
                    onTap: () => Navigator.pushNamed(context, '/cart'),
                    theme: theme,
                  ),
                  const SizedBox(width: 12),
                  _buildActionButton(
                    icon: Icons.assignment_outlined,
                    label: 'Orders',
                    onTap: () => Navigator.pushNamed(context, '/waiter/orders'),
                    theme: theme,
                  ),
                  const SizedBox(width: 12),
                  _buildActionButton(
                    icon: Icons.person_outline,
                    label: 'Profile',
                    onTap: () => Navigator.pushNamed(context, '/profile'),
                    theme: theme,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required String change,
    required IconData icon,
    required Color color,
    required ThemeData theme,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color),
                ),
                Text(
                  change,
                  style: TextStyle(
                    color: change.startsWith('+')
                        ? AppTheme.secondaryColor
                        : AppTheme.errorColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              value,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required ThemeData theme,
  }) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 32, color: theme.colorScheme.primary),
              const SizedBox(height: 8),
              Text(
                label,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SalesData {
  final String day;
  final double amount;

  SalesData(this.day, this.amount);
}
