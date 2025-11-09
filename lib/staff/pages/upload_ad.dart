import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Upload Ad Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Upload Ad Page'),
        ),
        body: const UploadAdPage(),
      ),
    );
  }
}

class UploadAdPage extends StatefulWidget {
  const UploadAdPage({super.key});

  @override
  State<UploadAdPage> createState() => _UploadAdPageState();
}

class _UploadAdPageState extends State<UploadAdPage> {
  final _formKey = GlobalKey<FormState>();
  final _shop = TextEditingController();
  final _notes = TextEditingController();

  // Frontend-only state
  bool _isVideo = false;     // false = photo, true = video
  bool _hasMedia = false;    // mock media attached
  int _totalPoints = 0;      // running points
  static const int _pointsPerAd = 5; // fixed points per ad

  @override
  void dispose() {
    _shop.dispose();
    _notes.dispose();
    super.dispose();
  }

  void _toggleAttach() {
    setState(() => _hasMedia = !_hasMedia);
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (!_hasMedia) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please attach a photo/video')),
        );
        return;
      }
      setState(() {
        _totalPoints += _pointsPerAd;
        _hasMedia = false;
        _shop.clear();
        _notes.clear();
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Ad submitted: +$_pointsPerAd points')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Points header
        Card(
          color: cs.primaryContainer,
          child: ListTile(
            leading: const Icon(Icons.star, size: 32),
            title: const Text('My Points'),
            subtitle: Text('$_totalPoints'),
            trailing: Chip(
              label: Text('+$_pointsPerAd per ad'),
              backgroundColor: cs.secondaryContainer,
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Form
        Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _shop,
                decoration: const InputDecoration(
                  labelText: 'Shop name',
                  prefixIcon: Icon(Icons.storefront),
                ),
                validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _notes,
                decoration: const InputDecoration(
                  labelText: 'Notes (optional)',
                  prefixIcon: Icon(Icons.note_alt_outlined),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 16),

              // Media type selector (Photo/Video)
              Align(
                alignment: Alignment.centerLeft,
                child: Text('Media type', style: Theme.of(context).textTheme.labelLarge),
              ),
              const SizedBox(height: 8),
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment<bool>(value: false, label: Text('Photo'), icon: Icon(Icons.image_outlined)),
                  ButtonSegment<bool>(value: true, label: Text('Video'), icon: Icon(Icons.videocam_outlined)),
                ],
                selected: {_isVideo},
                onSelectionChanged: (set) => setState(() => _isVideo = set.first),
              ),
              const SizedBox(height: 12),

              // Mock preview
              if (_hasMedia)
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    height: 180,
                    width: double.infinity,
                    color: Colors.black12,
                    alignment: Alignment.center,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(_isVideo ? Icons.videocam : Icons.image, size: 48),
                        const SizedBox(height: 8),
                        Text(_isVideo ? 'Mock video preview' : 'Mock photo preview'),
                      ],
                    ),
                  ),
                ),
              if (_hasMedia) const SizedBox(height: 12),

              // Attach/remove mock media
              OutlinedButton.icon(
                onPressed: _toggleAttach,
                icon: Icon(_hasMedia ? Icons.delete_outline : Icons.attach_file),
                label: Text(_hasMedia
                    ? 'Remove ${_isVideo ? "video" : "photo"} (mock)'
                    : 'Attach ${_isVideo ? "video" : "photo"} (mock)'),
              ),

              const SizedBox(height: 20),

              // Submit
              FilledButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.cloud_upload),
                label: const Text('Submit'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}