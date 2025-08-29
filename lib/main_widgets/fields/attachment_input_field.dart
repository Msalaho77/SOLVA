import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:solva/helper/file_picker_helper.dart';
import 'package:solva/helper/permission_helper.dart';
import 'package:solva/helper/styles.dart';
import 'package:solva/helper/text_styles.dart';

class AttachmentInputField extends StatefulWidget {
  final String labelText;
  final ValueChanged<File?> onFilePicked;
  final bool withBottomPadding;

  const AttachmentInputField({
    super.key,
    this.labelText = "Attachments",
    required this.onFilePicked,
    this.withBottomPadding = true,
  });

  @override
  State<AttachmentInputField> createState() => _AttachmentInputFieldState();
}

class _AttachmentInputFieldState extends State<AttachmentInputField> {
  File? _selectedFile;

  Future<void> _pickFile() async {
    final hasPermission = await PermissionHelper.checkStoragePermission();
    if (!hasPermission && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Storage permission is required to pick a file."))
      );
      return;
    }

    await FilePickerHelper.pickFile(
      type: FileType.any,
      isSingleFile: true,
      onSelected: (File file) {
        setState(() {
          _selectedFile = file;
        });
        widget.onFilePicked(file);
      },
      onCanceld: () {},
    );
  }

  void _clearSelection() {
    setState(() {
      _selectedFile = null;
    });
    widget.onFilePicked(null);
  }

  @override
  Widget build(BuildContext context) {
    final String fileName = _selectedFile != null
        ? _selectedFile!.path.split('/').last
        : tr("No file chosen");

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          tr(widget.labelText),
          style: AppTextStyles.w400.copyWith(fontSize: 14.sp, color: Styles.BLACK_COLOR),
        ),
        SizedBox(height: 8.h),
        InkWell(
          onTap: _pickFile,
          borderRadius: BorderRadius.circular(10.r),
          child: Container(
            height: 56.h,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            decoration: BoxDecoration(
              color: Styles.WHITE_COLOR,
              border: Border.all(color: Styles.BORDER_COLOR, width: 1),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  child: Text(
                    tr("Choose File"),
                    style: AppTextStyles.w500.copyWith(fontSize: 13.sp),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    fileName,
                    style: AppTextStyles.w400.copyWith(
                      fontSize: 14.sp,
                      color: _selectedFile != null ? Styles.BLACK_COLOR : Styles.GREY_COLOR,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
                if (_selectedFile != null)
                  IconButton(
                    icon: Icon(Icons.close, size: 20.sp, color: Colors.grey.shade600),
                    onPressed: _clearSelection,
                    splashRadius: 20,
                  )
              ],
            ),
          ),
        ),
        if (widget.withBottomPadding) SizedBox(height: 16.h),
      ],
    );
  }
}