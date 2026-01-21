import 'package:flutter/material.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/utils/network_utils.dart';

class ApiDebugScreen extends StatefulWidget {
  const ApiDebugScreen({super.key});

  @override
  State<ApiDebugScreen> createState() => _ApiDebugScreenState();
}

class _ApiDebugScreenState extends State<ApiDebugScreen> {
  bool _isChecking = false;
  String _connectionStatus = '';
  Map<String, dynamic> _menuEndpointStatus = {};
  Map<String, dynamic> _categoryEndpointStatus = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('API Debug')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Current Base URL:',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: SelectableText(
                  baseUrl,
                  style: const TextStyle(fontFamily: 'monospace'),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _isChecking ? null : _checkEndpoints,
              child: _isChecking
                  ? const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(width: 8),
                        Text('Checking...'),
                      ],
                    )
                  : const Text('Check API Endpoints'),
            ),
            const SizedBox(height: 20),
            if (_connectionStatus.isNotEmpty)
              Card(
                color: _connectionStatus.contains('✓')
                    ? Colors.green.shade50
                    : Colors.red.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(_connectionStatus),
                ),
              ),
            const SizedBox(height: 20),
            if (_menuEndpointStatus.isNotEmpty)
              _buildEndpointCard(
                'Menu Endpoint ($baseUrl/menu)',
                _menuEndpointStatus,
              ),
            const SizedBox(height: 16),
            if (_categoryEndpointStatus.isNotEmpty)
              _buildEndpointCard(
                'Category Endpoint ($baseUrl/category)',
                _categoryEndpointStatus,
              ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pushReplacementNamed('/menu');
              },
              child: const Text('Go to Menu Screen'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEndpointCard(String title, Map<String, dynamic> status) {
    final isSuccess = status['statusCode'] == 200;

    return Card(
      color: isSuccess ? Colors.green.shade50 : Colors.red.shade50,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text('Status Code: ${status['statusCode'] ?? 'N/A'}'),
            if (status['contentType'] != null)
              Text('Content-Type: ${status['contentType']}'),
            if (status['bodyLength'] != null)
              Text('Response Length: ${status['bodyLength']} bytes'),
            if (status['bodyPreview'] != null) ...[
              const SizedBox(height: 8),
              const Text('Response Preview:'),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: SelectableText(
                  status['bodyPreview'].toString(),
                  style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
                ),
              ),
            ],
            if (status['error'] != null)
              Text(
                'Error: ${status['error']}',
                style: const TextStyle(color: Colors.red),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _checkEndpoints() async {
    setState(() {
      _isChecking = true;
      _connectionStatus = '';
      _menuEndpointStatus = {};
      _categoryEndpointStatus = {};
    });

    // Check server connection
    final isConnected = await NetworkUtils.checkServerConnection();

    setState(() {
      _connectionStatus = isConnected
          ? '✓ Server is reachable'
          : '✗ Unable to connect to server. Check:'
                '\n1. Server is running'
                '\n2. Base URL is correct'
                '\n3. Network connection';
    });

    // Check menu endpoint
    final menuStatus = await NetworkUtils.checkEndpoint('/menu');
    setState(() {
      _menuEndpointStatus = menuStatus;
    });

    // Check category endpoint
    final categoryStatus = await NetworkUtils.checkEndpoint('/category');
    setState(() {
      _categoryEndpointStatus = categoryStatus;
    });

    setState(() {
      _isChecking = false;
    });
  }
}
