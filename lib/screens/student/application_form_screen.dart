
import 'package:flutter/material.dart';
import '../../models/internship_model.dart';
import '../../models/application_model.dart';
import '../../services/database_service.dart';
import '../../utils/constants.dart';
import '../../utils/validators.dart';

class ApplicationFormScreen extends StatefulWidget {
  final InternshipModel internship;
  final String studentId;
  final String studentName;
  final String studentEmail;

  const ApplicationFormScreen({
    Key? key,
    required this.internship,
    required this.studentId,
    required this.studentName,
    required this.studentEmail,
  }) : super(key: key);

  @override
  State<ApplicationFormScreen> createState() => _ApplicationFormScreenState();
}

class _ApplicationFormScreenState extends State<ApplicationFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _coverLetterController = TextEditingController();
  final _cvLinkController = TextEditingController();
  final _certificateLinkController = TextEditingController();
  final _transcriptLinkController = TextEditingController();
  final DatabaseService _databaseService = DatabaseService();

  bool _isSubmitting = false;

  @override
  void dispose() {
    _coverLetterController.dispose();
    _cvLinkController.dispose();
    _certificateLinkController.dispose();
    _transcriptLinkController.dispose();
    super.dispose();
  }

  Future<void> _submitApplication() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isSubmitting = true;
      });

      try {
        // Create application with links
        final application = ApplicationModel(
          id: '',
          studentId: widget.studentId,
          studentName: widget.studentName,
          studentEmail: widget.studentEmail,
          internshipId: widget.internship.id,
          internshipTitle: widget.internship.title,
          companyId: widget.internship.companyId,
          companyName: widget.internship.companyName,
          coverLetter: _coverLetterController.text.trim(),
          cvUrl: _cvLinkController.text.trim(),
          certificateUrl: _certificateLinkController.text.trim().isEmpty
              ? null
              : _certificateLinkController.text.trim(),
          transcriptUrl: _transcriptLinkController.text.trim().isEmpty
              ? null
              : _transcriptLinkController.text.trim(),
          appliedAt: DateTime.now(),
        );

        await _databaseService.createApplication(application);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(AppConstants.successApply),
              backgroundColor: AppConstants.successColor,
            ),
          );
          Navigator.pop(context);
          Navigator.pop(context);
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: $e'),
              backgroundColor: AppConstants.errorColor,
            ),
          );
        }
      } finally {
        if (mounted) {
          setState(() {
            _isSubmitting = false;
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Lamaran'),
        backgroundColor: AppConstants.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Internship Info Card
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(AppConstants.paddingMedium),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.internship.title,
                        style: TextStyle(
                          fontSize: AppConstants.fontSizeLarge,
                          fontWeight: FontWeight.bold,
                          color: AppConstants.primaryColor,
                        ),
                      ),
                      const SizedBox(height: AppConstants.paddingSmall),
                      Text(
                        widget.internship.companyName,
                        style: TextStyle(
                          fontSize: AppConstants.fontSizeMedium,
                          color: AppConstants.textSecondaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.paddingLarge),

              // Cover Letter
              Text(
                'Surat Lamaran',
                style: TextStyle(
                  fontSize: AppConstants.fontSizeLarge,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppConstants.paddingSmall),
              TextFormField(
                controller: _coverLetterController,
                maxLines: 8,
                decoration: InputDecoration(
                  hintText: 'Tuliskan alasan Anda melamar posisi ini...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      AppConstants.radiusMedium,
                    ),
                  ),
                ),
                validator: (value) =>
                    Validators.validateRequired(value, 'Surat lamaran'),
              ),
              const SizedBox(height: AppConstants.paddingLarge),

              // Info Box
              Container(
                padding: const EdgeInsets.all(AppConstants.paddingMedium),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(
                    AppConstants.radiusMedium,
                  ),
                  border: Border.all(color: Colors.blue.shade200),
                ),
                child: Row(
                  children: [
                    Icon(Icons.info_outline, color: Colors.blue.shade700),
                    const SizedBox(width: AppConstants.paddingSmall),
                    Expanded(
                      child: Text(
                        'Upload dokumen Anda ke Google Drive atau Dropbox, lalu paste link-nya di bawah ini. Pastikan link dapat diakses oleh siapa saja (Anyone with the link can view).',
                        style: TextStyle(
                          fontSize: AppConstants.fontSizeSmall,
                          color: Colors.blue.shade900,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppConstants.paddingLarge),

              // CV Link
              Text(
                'Link CV (Google Drive/Dropbox) *',
                style: TextStyle(
                  fontSize: AppConstants.fontSizeLarge,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppConstants.paddingSmall),
              TextFormField(
                controller: _cvLinkController,
                decoration: InputDecoration(
                  hintText: 'https://drive.google.com/file/d/...',
                  prefixIcon: const Icon(Icons.link),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      AppConstants.radiusMedium,
                    ),
                  ),
                  helperText: 'Contoh: https://drive.google.com/file/d/1ABC...',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Link CV wajib diisi';
                  }
                  if (!value.startsWith('http://') &&
                      !value.startsWith('https://')) {
                    return 'Link harus dimulai dengan http:// atau https://';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppConstants.paddingMedium),

              // Certificate Link
              Text(
                'Link Sertifikat (Opsional)',
                style: TextStyle(
                  fontSize: AppConstants.fontSizeLarge,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppConstants.paddingSmall),
              TextFormField(
                controller: _certificateLinkController,
                decoration: InputDecoration(
                  hintText: 'https://drive.google.com/file/d/...',
                  prefixIcon: const Icon(Icons.link),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      AppConstants.radiusMedium,
                    ),
                  ),
                ),
                validator: (value) {
                  if (value != null && value.trim().isNotEmpty) {
                    if (!value.startsWith('http://') &&
                        !value.startsWith('https://')) {
                      return 'Link harus dimulai dengan http:// atau https://';
                    }
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppConstants.paddingMedium),

              // Transcript Link
              Text(
                'Link Transkrip Nilai (Opsional)',
                style: TextStyle(
                  fontSize: AppConstants.fontSizeLarge,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppConstants.paddingSmall),
              TextFormField(
                controller: _transcriptLinkController,
                decoration: InputDecoration(
                  hintText: 'https://drive.google.com/file/d/...',
                  prefixIcon: const Icon(Icons.link),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      AppConstants.radiusMedium,
                    ),
                  ),
                ),
                validator: (value) {
                  if (value != null && value.trim().isNotEmpty) {
                    if (!value.startsWith('http://') &&
                        !value.startsWith('https://')) {
                      return 'Link harus dimulai dengan http:// atau https://';
                    }
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppConstants.paddingXLarge),

              // Submit Button
              ElevatedButton(
                onPressed: _isSubmitting ? null : _submitApplication,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppConstants.primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    vertical: AppConstants.paddingMedium,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      AppConstants.radiusMedium,
                    ),
                  ),
                ),
                child: _isSubmitting
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      )
                    : const Text(
                        'Kirim Lamaran',
                        style: TextStyle(
                          fontSize: AppConstants.fontSizeLarge,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
