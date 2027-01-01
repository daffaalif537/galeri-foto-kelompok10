import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/photo.dart';
import '../services/services.dart';
class FormPhotoPage extends StatefulWidget {
  final Photo? photo; // null = mode tambah, terisi = mode edit
  const FormPhotoPage({super.key, this.photo});
  @override
  State<FormPhotoPage> createState() => _FormPhotoPageState();
}
class _FormPhotoPageState extends State<FormPhotoPage> {
final _formKey = GlobalKey<FormState>();
late final TextEditingController _judul;
late final TextEditingController _deskripsi;
XFile? _gambarBaru;
bool _menyimpan = false;
bool get _modeEdit => widget.photo != null;