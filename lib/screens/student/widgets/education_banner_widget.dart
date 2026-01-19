import 'package:flutter/material.dart';
import '../../../utils/constants.dart';

class EducationBannerWidget extends StatefulWidget {
  const EducationBannerWidget({Key? key}) : super(key: key);

  @override
  State<EducationBannerWidget> createState() => _EducationBannerWidgetState();
}

class _EducationBannerWidgetState extends State<EducationBannerWidget> {
  int _currentIndex = 0;

  final List<Map<String, String>> _tips = [
    {
      'title': '💡 Tips Memilih Tempat Magang',
      'content':
          'Pilih perusahaan yang sesuai dengan jurusan dan minat Anda. Pertimbangkan lokasi, durasi, dan benefit yang ditawarkan.',
    },
    {
      'title': '📎 Dokumen yang Harus Disiapkan',
      'content':
          'Siapkan CV, surat pengantar, foto 3x4, dan sertifikat prestasi. Pastikan semua dokumen lengkap sebelum apply.',
    },
    {
      'title': '⚠️ Kesalahan Umum Saat Apply',
      'content':
          'Jangan lupa melengkapi profil 100%, gunakan CV profesional, dan perhatikan deadline pendaftaran setiap lowongan.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final tip = _tips[_currentIndex];

    return Container(
      margin: const EdgeInsets.all(AppConstants.paddingMedium),
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade50, Colors.blue.shade100],
        ),
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        border: Border.all(color: Colors.blue.shade300, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            tip['title']!,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            tip['content']!,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade700,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: List.generate(
                  _tips.length,
                  (index) => Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: index == _currentIndex
                          ? Colors.blue
                          : Colors.blue.shade200,
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  if (_currentIndex > 0)
                    IconButton(
                      icon: const Icon(Icons.arrow_back, size: 20),
                      onPressed: () {
                        setState(() {
                          _currentIndex = (_currentIndex - 1) % _tips.length;
                        });
                      },
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  const SizedBox(width: 8),
                  if (_currentIndex < _tips.length - 1)
                    IconButton(
                      icon: const Icon(Icons.arrow_forward, size: 20),
                      onPressed: () {
                        setState(() {
                          _currentIndex = (_currentIndex + 1) % _tips.length;
                        });
                      },
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
