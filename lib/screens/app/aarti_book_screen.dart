import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class AartiBookScreen extends StatefulWidget {
  const AartiBookScreen({super.key});

  @override
  State<AartiBookScreen> createState() => _AartiBookScreenState();
}

class _AartiBookScreenState extends State<AartiBookScreen> {
  bool _isLoading = true;
  String? _error;
  String? _localPath;
  PDFViewController? _pdfViewController;
  double _zoomLevel = 1.0;
  static const double _minZoom = 0.5;
  static const double _maxZoom = 3.0;
  static const double _zoomStep = 0.25;

  @override
  void initState() {
    super.initState();
    _loadPDF();
    // Lock to landscape initially
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  @override
  void dispose() {
    // Reset orientation when leaving the screen
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );

    super.dispose();
  }

  Future<void> _loadPDF() async {
    try {
      setState(() {
        _isLoading = true;
        _error = null;
      });

      final directory = await getTemporaryDirectory();
      final file = File('${directory.path}/aarti_book.pdf');

      if (!await file.exists()) {
        final data = await rootBundle.load('assets/aarti_book.pdf');
        final bytes = data.buffer.asUint8List();
        await file.writeAsBytes(bytes);
      }

      setState(() {
        _localPath = file.path;
        _isLoading = false;
      });
    } catch (e) {
      log('Error loading PDF: $e');
      setState(() {
        _error = 'Failed to load PDF. Please try again.';
        _isLoading = false;
      });
    }
  }

  void _zoomIn() {
    if (_zoomLevel < _maxZoom) {
      setState(() {
        _zoomLevel = (_zoomLevel + _zoomStep).clamp(_minZoom, _maxZoom);
      });
    }
  }

  void _zoomOut() {
    if (_zoomLevel > _minZoom) {
      setState(() {
        _zoomLevel = (_zoomLevel - _zoomStep).clamp(_minZoom, _maxZoom);
      });
    }
  }

  void _resetZoom() {
    setState(() {
      _zoomLevel = 1.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // PDF View with Zoom
          if (_localPath != null)
            Transform.scale(
              scale: _zoomLevel,
              child: Center(child: _buildPDFView()),
            ),

          // Loading Indicator
          if (_isLoading) const Center(child: CircularProgressIndicator()),

          // Error View
          if (_error != null)
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 48.sp, color: Colors.red),
                  SizedBox(height: 2.h),
                  Text(
                    'Error loading PDF: $_error',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16.sp),
                  ),
                  SizedBox(height: 2.h),
                  ElevatedButton(
                    onPressed: _loadPDF,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),

          // Navigation and Zoom Controls
          Positioned(
            left: 16,
            top: 16,
            child: Row(
              children: [
                FloatingActionButton(
                  mini: true,

                  onPressed: () => Get.back(),
                  child: const Icon(Icons.arrow_back),
                ),
                SizedBox(width: 8),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.zoom_out, color: Colors.white),
                        onPressed: _zoomOut,
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          '${(_zoomLevel * 100).toInt()}%',
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.zoom_in, color: Colors.white),
                        onPressed: _zoomIn,
                      ),
                      IconButton(
                        icon: const Icon(Icons.refresh, color: Colors.white),
                        onPressed: _resetZoom,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPDFView() {
    return PDFView(
      filePath: _localPath!,
      enableSwipe: true,
      swipeHorizontal: false,
      autoSpacing: true,
      pageFling: true,
      pageSnap: true,
      fitPolicy: FitPolicy.WIDTH,
      preventLinkNavigation: false,
      onViewCreated: (PDFViewController controller) {
        _pdfViewController = controller;
      },
      onError: (error) {
        log('PDF Error: ${error.toString()}');
        setState(() {
          _error = 'Failed to load PDF. Please try again.';
          _isLoading = false;
        });
      },
      onPageError: (page, error) {
        log('PDF Page Error: ${error.toString()}');
        setState(() {
          _error = 'Error on page $page. Please try again.';
        });
      },
      onRender: (pages) {
        setState(() {
          _isLoading = false;
        });
      },
    );
  }
}
