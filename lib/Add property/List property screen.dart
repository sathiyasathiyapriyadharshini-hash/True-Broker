import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:true_broker_main/Listing%20page/My%20listing%20screen.dart';
import 'dart:io';
import '../Listing page/Listing Manager.dart';
import '../home screen/Detail screen.dart';

Color _resolveColor(BuildContext context, Color lightColor, Color darkColor) {
  return Theme.of(context).brightness == Brightness.light
      ? lightColor
      : darkColor;
}

class ListYourPropertyPage extends StatefulWidget {
  const ListYourPropertyPage({super.key});

  @override
  State<ListYourPropertyPage> createState() => _ListYourPropertyPageState();
}

class _ListYourPropertyPageState extends State<ListYourPropertyPage> {
  final _formKey = GlobalKey<FormState>();

  String? _propertyType;
  String? _transactionType;
  String? _bedrooms;
  String? _bathrooms;
  String? _price;
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();
  final TextEditingController _zipController = TextEditingController();
  final TextEditingController _countryController = TextEditingController();
  final TextEditingController _areaController = TextEditingController();
  final TextEditingController _yearBuiltController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _historyController = TextEditingController();
  final TextEditingController _ecologyController = TextEditingController();

  static const double _minPrice = 100000.0;
  static const double _maxPrice = 100000000.0;
  double _selectedPriceValue = _minPrice;

  bool _hasParking = false;
  bool _hasSwimmingPool = false;
  bool _hasGym = false;
  bool _hasSecurity = false;
  bool _hasService = false;
  bool _hasBackup = false;
  bool _hasTransport = false;
  bool _hasSchool = false;
  bool _hasHospital = false;

  final TextEditingController _contactPersonController =
      TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  final ImagePicker _picker = ImagePicker();
  List<XFile> _capturedImages = [];

  @override
  void dispose() {
    _descriptionController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _zipController.dispose();
    _countryController.dispose();
    _areaController.dispose();
    _yearBuiltController.dispose();
    _priceController.dispose();
    _historyController.dispose();
    _ecologyController.dispose();
    _contactPersonController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _takePhoto() async {
    try {
      final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
      if (photo != null) {
        setState(() {
          _capturedImages.add(photo);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error taking photo: $e')));
    }
  }

  Future<void> _pickFromGallery() async {
    try {
      final List<XFile>? images = await _picker.pickMultiImage();
      if (images != null && images.isNotEmpty) {
        setState(() {
          _capturedImages.addAll(images);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error selecting images: $e')));
    }
  }

  void _showSuccessScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SubmissionSuccessScreen()),
    );
  }

  String _formatPrice(double price) {
    if (price >= 10000000) {
      return '₹${(price / 10000000).toStringAsFixed(1)} Cr';
    } else if (price >= 100000) {
      return '₹${(price / 100000).toStringAsFixed(1)} Lacs';
    } else {
      final formatter = price.toInt().toString().replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
        (Match m) => '${m[1]},',
      );
      return '₹$formatter';
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = Theme.of(context).textTheme.bodyMedium?.color;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'List Your Property',
          style: GoogleFonts.lato(
            color: Colors.white,
            fontWeight: FontWeight.w500,
            fontSize: screenWidth * 0.050,
          ),
        ),
        titleSpacing: 0,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionHeader('Basic Information'),
              _buildDropdownField(
                label: 'Property Type*',
                value: _propertyType,
                items: const ['House', 'Apartment', 'Land'],
                onChanged: (value) => setState(() => _propertyType = value),
                hintText: 'Select property type',
              ),
              _buildDropdownField(
                label: 'Transaction Type*',
                value: _transactionType,
                items: const ['Sell', 'Rent', 'Lease'],
                onChanged: (value) => setState(() => _transactionType = value),
                hintText: 'Select transaction type',
              ),
              _buildTextField(
                label: 'Description*',
                controller: _descriptionController,
                maxLines: 3,
              ),

              _buildSectionHeader('Location Details'),
              _buildTextField(
                label: 'Full Address*',
                controller: _addressController,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _buildTextField(
                      label: 'City*',
                      controller: _cityController,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildTextField(
                      label: 'State/Province*',
                      controller: _stateController,
                    ),
                  ),
                ],
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _buildTextField(
                      label: 'ZIP/Postal Code',
                      controller: _zipController,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildTextField(
                      label: 'Country*',
                      controller: _countryController,
                    ),
                  ),
                ],
              ),

              _buildSectionHeader('Property Details'),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    // Wrap each dropdown with Expanded
                    child: _buildSmallDropdownField(
                      label: 'Bedrooms',
                      value: _bedrooms,
                      items: const [
                        '1',
                        '2',
                        '3',
                      ], // You might want to add more options like '4+'
                      onChanged: (value) => setState(() => _bedrooms = value),
                      hintText: 'Select',
                    ),
                  ),
                  const SizedBox(width: 16), // Increase spacing a bit
                  Expanded(
                    // Wrap each dropdown with Expanded
                    child: _buildSmallDropdownField(
                      label: 'Bathrooms',
                      value: _bathrooms,
                      items: const [
                        '1',
                        '2',
                        '3',
                      ], // You might want to add more options like '4+'
                      onChanged: (value) => setState(() => _bathrooms = value),
                      hintText: 'Select',
                    ),
                  ),
                ],
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _buildTextField(
                      label: 'Area (sq ft)*',
                      controller: _areaController,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildTextField(
                      label: 'Year Built',
                      controller: _yearBuiltController,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),

              _buildSectionHeader('Amenities'),
              _buildAmenitiesCheckboxes(),

              _buildSectionHeader('Price*'),
              const SizedBox(height: 5),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _formatPrice(_minPrice),
                      style: GoogleFonts.lato(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                    Text(
                      _formatPrice(_selectedPriceValue),
                      style: GoogleFonts.lato(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    Text(
                      _formatPrice(_maxPrice),
                      style: GoogleFonts.lato(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                  ],
                ),
              ),
              Slider(
                value: _selectedPriceValue,
                min: _minPrice,
                max: _maxPrice,
                divisions: 100,
                activeColor: Theme.of(context).primaryColor,
                label: _formatPrice(_selectedPriceValue),
                onChanged: (double value) {
                  setState(() {
                    _selectedPriceValue = value;
                  });
                },
              ),
              const SizedBox(height: 12),

              _buildSectionHeader('Photos & Videos'),
              GestureDetector(
                onTap: _pickFromGallery,
                child: Center(
                  child: Container(
                    height: 120,
                    width: screenWidth * 0.7,
                    decoration: BoxDecoration(
                      border: Border.all(color: Theme.of(context).dividerColor),
                      borderRadius: BorderRadius.circular(20),
                      color: Theme.of(context).cardColor,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.file_copy,
                          size: 40,
                          color: Theme.of(context).hintColor,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Select file',
                          style: GoogleFonts.lato(
                            color: Theme.of(context).hintColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),
              if (_capturedImages.isNotEmpty) ...[
                _buildSectionHeader('Selected Images'),
                SizedBox(
                  height: 100,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _capturedImages.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Stack(
                          children: [
                            Image.file(
                              File(_capturedImages[index].path),
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,
                            ),
                            Positioned(
                              top: 0,
                              right: 0,
                              child: IconButton(
                                icon: const Icon(
                                  Icons.close,
                                  color: Colors.red,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _capturedImages.removeAt(index);
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
              ],

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 60),
                child: Row(
                  children: [
                    Expanded(
                      child: Divider(
                        thickness: 1,
                        color: Theme.of(context).dividerColor,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        'or',
                        style: GoogleFonts.lato(
                          color: Theme.of(context).textTheme.bodySmall?.color,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        thickness: 1,
                        color: Theme.of(context).dividerColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: InkWell(
                  onTap: _takePhoto,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 35,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Theme.of(context).dividerColor),
                      borderRadius: BorderRadius.circular(16),
                      color: Theme.of(
                        context,
                      ).primaryColor.withOpacity(isDark ? 0.2 : 0.1),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.camera_alt,
                          color: Theme.of(context).primaryColor,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Open Camera & Take Photo',
                          style: GoogleFonts.lato(
                            color: Color(0xff1E8540),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              _buildSectionHeader('Contact Information'),
              const SizedBox(height: 8),
              _buildTextField(
                label: 'Contact Person*',
                controller: _contactPersonController,
              ),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      label: 'Email*',
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildTextField(
                      label: 'Phone*',
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),
              Center(
                child: SizedBox(
                  width: 200,
                  height: 45,
                  child: ElevatedButton(
                    onPressed: _submitForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).primaryColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Submit for Review',
                      style: GoogleFonts.lato(fontSize: 16),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (_propertyType == null ||
          _transactionType == null ||
          _descriptionController.text.isEmpty ||
          _addressController.text.isEmpty ||
          _cityController.text.isEmpty ||
          _stateController.text.isEmpty ||
          _countryController.text.isEmpty ||
          _areaController.text.isEmpty ||
          _contactPersonController.text.isEmpty ||
          _emailController.text.isEmpty ||
          _phoneController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please fill all required fields')),
        );
        return;
      }

      if (!RegExp(
        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
      ).hasMatch(_emailController.text)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please enter a valid email address')),
        );
        return;
      }

      final listing = {
        "image": _capturedImages.isNotEmpty
            ? _capturedImages.first.path
            : "assets/images/placeholder.jpg", // fallback image

        "title": _propertyType ?? "Property",

        "price": _formatPrice(_selectedPriceValue),

        "date": DateFormat('dd MMM yyyy').format(DateTime.now()),
      };

      // ✅ SAVE TO LISTING MANAGER
      ListingManager.instance.addListing(listing);

      // ✅ SHOW SUCCESS SCREEN
      _showSuccessScreen();

      print('Property Type: $_propertyType');
      print('Transaction Type: $_transactionType');
      print('Description: ${_descriptionController.text}');
      print('Area: ${_areaController.text}');
      print('Year Built: ${_yearBuiltController.text}');
      print('Price: ${_selectedPriceValue.toInt()}');
      print('Contact Person: ${_contactPersonController.text}');
      print('Email: ${_emailController.text}');
      print('Phone: ${_phoneController.text}');
      print('Number of images: ${_capturedImages.length}');
    }
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 8),
      child: Text(
        title,
        style: GoogleFonts.lato(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Color(0xff1E8540),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String? label,
    required TextEditingController controller,
    int maxLines = 1,
    TextInputType? keyboardType,
    Widget? prefixIcon,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                label,
                style: GoogleFonts.lato(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).primaryColor,
                ),
              ),
            ),
          TextFormField(
            controller: controller,
            maxLines: maxLines,
            keyboardType: keyboardType,
            style: Theme.of(context).textTheme.bodyMedium,
            decoration: InputDecoration(
              prefixIcon: prefixIcon,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Theme.of(context).dividerColor),
              ),
              contentPadding: const EdgeInsets.all(12),
              fillColor: Theme.of(context).inputDecorationTheme.fillColor,
              filled: Theme.of(context).inputDecorationTheme.filled,
            ),
            validator: (value) {
              if (label != null &&
                  label.endsWith('*') &&
                  (value == null || value.isEmpty)) {
                return 'This field is required';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    String? hintText,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label.isNotEmpty)
            Text(
              label,
              style: GoogleFonts.lato(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).primaryColor,
              ),
            ),
          if (label.isNotEmpty) const SizedBox(height: 4),
          DropdownButtonFormField<String>(
            value: value,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Theme.of(context).dividerColor),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              fillColor: Theme.of(context).inputDecorationTheme.fillColor,
              filled: Theme.of(context).inputDecorationTheme.filled,
            ),
            hint: hintText != null
                ? Text(
                    hintText,
                    style: GoogleFonts.lato(
                      fontSize: 12,
                      color: Theme.of(context).hintColor,
                    ),
                  )
                : null,
            items: items
                .map(
                  (item) => DropdownMenuItem(
                    value: item,
                    child: Text(
                      item,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                )
                .toList(),
            onChanged: onChanged,
            validator: (value) {
              if (label.endsWith('*') && (value == null || value.isEmpty)) {
                return 'This field is required';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSmallDropdownField({
    required String label,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    String? hintText,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label.isNotEmpty)
            Text(
              label,
              style: GoogleFonts.lato(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).primaryColor,
              ),
            ),
          if (label.isNotEmpty) const SizedBox(height: 4),
          Container(
            // REMOVE the constraints to allow more width
            // constraints: const BoxConstraints(maxWidth: 120), // <-- Remove or increase this
            child: DropdownButtonFormField<String>(
              value: value,
              isExpanded: true, // Add this to make it take available width
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Theme.of(context).dividerColor),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                fillColor: Theme.of(context).inputDecorationTheme.fillColor,
                filled: Theme.of(context).inputDecorationTheme.filled,
              ),
              hint: hintText != null
                  ? Text(
                      hintText,
                      style: GoogleFonts.lato(
                        fontSize: 12,
                        color: Theme.of(context).hintColor,
                      ),
                    )
                  : null,
              items: items.map((item) {
                return DropdownMenuItem(
                  value: item,
                  child: Text(
                    item,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                );
              }).toList(),
              onChanged: onChanged,
              validator: (value) {
                if (label.endsWith('*') && (value == null || value.isEmpty)) {
                  return 'Required';
                }
                return null;
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAmenitiesCheckboxes() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Wrap(
        spacing: 8,
        runSpacing: 4,
        children: [
          _amenityItem(
            title: 'Parking',
            value: _hasParking,
            onChanged: (v) => setState(() => _hasParking = v ?? false),
          ),
          _amenityItem(
            title: 'Swimming Pool',
            value: _hasSwimmingPool,
            onChanged: (v) => setState(() => _hasSwimmingPool = v ?? false),
          ),
          _amenityItem(
            title: 'Gym',
            value: _hasGym,
            onChanged: (v) => setState(() => _hasGym = v ?? false),
          ),
          _amenityItem(
            title: '24/7 Security',
            value: _hasSecurity,
            onChanged: (v) => setState(() => _hasSecurity = v ?? false),
          ),
          _amenityItem(
            title: '24/7 Water Service',
            value: _hasService,
            onChanged: (v) => setState(() => _hasService = v ?? false),
          ),
          _amenityItem(
            title: 'Power Backup',
            value: _hasBackup,
            onChanged: (v) => setState(() => _hasBackup = v ?? false),
          ),
          _amenityItem(
            title: 'Public Transport',
            value: _hasTransport,
            onChanged: (v) => setState(() => _hasTransport = v ?? false),
          ),
          _amenityItem(
            title: 'Near School',
            value: _hasSchool,
            onChanged: (v) => setState(() => _hasSchool = v ?? false),
          ),
          _amenityItem(
            title: 'Near Hospital',
            value: _hasHospital,
            onChanged: (v) => setState(() => _hasHospital = v ?? false),
          ),
        ],
      ),
    );
  }

  Widget _amenityItem({
    required String title,
    required bool value,
    required Function(bool?) onChanged,
  }) {
    return SizedBox(
      width: MediaQuery.of(context).size.width / 2 - 20,
      child: InkWell(
        onTap: () => onChanged(!value),
        borderRadius: BorderRadius.circular(8),
        child: Row(
          children: [
            Checkbox(
              value: value,
              onChanged: onChanged,
              activeColor: Theme.of(context).primaryColor,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.lato(
                  fontSize: 14,
                  color: Theme.of(context).textTheme.bodyMedium?.color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SubmissionSuccessScreen extends StatefulWidget {
  const SubmissionSuccessScreen({super.key});

  @override
  State<SubmissionSuccessScreen> createState() =>
      _SubmissionSuccessScreenState();
}

class _SubmissionSuccessScreenState extends State<SubmissionSuccessScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const MyListingsScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/gif/tickbox.gif', width: 150, height: 150),
              const SizedBox(height: 20),
              Text(
                'Submitted Successfully!',
                style: GoogleFonts.lato(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).primaryColor,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
