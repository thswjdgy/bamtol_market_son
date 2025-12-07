import 'dart:io';

import 'package:bamtol_market_app/common/components/app_font.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

/// 이미지 다중 선택 뷰 (목업 버전 - image_picker 사용)
/// photo_manager 대신 image_picker를 사용하여 Firebase 없이 동작
class MultifulImageView extends StatefulWidget {
  final List<File>? initImages;
  const MultifulImageView({
    super.key,
    this.initImages,
  });

  @override
  State<MultifulImageView> createState() => _MultifulImageViewState();
}

class _MultifulImageViewState extends State<MultifulImageView> {
  List<File> selectedImages = [];
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    if (widget.initImages != null) {
      selectedImages.addAll([...widget.initImages!]);
    }
  }

  Future<void> _pickImages() async {
    final List<XFile> images = await _picker.pickMultiImage();
    setState(() {
      for (var image in images) {
        if (selectedImages.length < 10) {
          selectedImages.add(File(image.path));
        }
      }
    });
  }

  void _removeImage(int index) {
    setState(() {
      selectedImages.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff212123),
      appBar: AppBar(
        backgroundColor: const Color(0xff212123),
        title: const AppFont(
          '사진 선택',
          fontWeight: FontWeight.bold,
          size: 18,
        ),
        actions: [
          GestureDetector(
            onTap: () {
              if (selectedImages.isNotEmpty) {
                Get.back(result: selectedImages);
              }
            },
            child: const Padding(
              padding: EdgeInsets.only(top: 20.0, right: 25),
              child: AppFont(
                '완료',
                color: Color(0xffED7738),
                size: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          )
        ],
      ),
      body: Column(
        children: [
          // 선택된 이미지 목록
          if (selectedImages.isNotEmpty)
            Container(
              height: 120,
              padding: const EdgeInsets.all(10),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: selectedImages.length,
                itemBuilder: (context, index) {
                  return Stack(
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        margin: const EdgeInsets.only(right: 10),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.file(
                            selectedImages[index],
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 0,
                        right: 10,
                        child: GestureDetector(
                          onTap: () => _removeImage(index),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            padding: const EdgeInsets.all(4),
                            child: const Icon(
                              Icons.close,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 4,
                        left: 4,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xffED7738),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: AppFont(
                            '${index + 1}',
                            size: 12,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          const Divider(color: Color(0xff3C3C3E)),
          // 이미지 추가 버튼
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: _pickImages,
                    child: Container(
                      padding: const EdgeInsets.all(30),
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xff3C3C3E)),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.add_photo_alternate_outlined,
                            size: 60,
                            color: Color(0xffED7738),
                          ),
                          const SizedBox(height: 10),
                          const AppFont(
                            '갤러리에서 사진 선택',
                            size: 16,
                            color: Colors.white,
                          ),
                          const SizedBox(height: 5),
                          AppFont(
                            '${selectedImages.length}/10 선택됨',
                            size: 13,
                            color: const Color(0xff6D7179),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
