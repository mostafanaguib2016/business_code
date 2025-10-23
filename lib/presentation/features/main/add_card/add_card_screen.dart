import 'dart:io';

import 'package:bussiness_code/data/models/card_model.dart';
import 'package:bussiness_code/presentation/features/main/bloc/card_bloc.dart';
import 'package:bussiness_code/presentation/features/main/bloc/card_event.dart';
import 'package:bussiness_code/presentation/widgets/text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class AddCardScreen extends StatefulWidget {
  const AddCardScreen({super.key});

  @override
  State<AddCardScreen> createState() => _AddCardScreenState();
}

class _AddCardScreenState extends State<AddCardScreen> {

  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final titleController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final websiteController = TextEditingController();

  File? _pickedImage;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
      preferredCameraDevice: CameraDevice.rear,
    );

    if (picked != null) {
      setState(() => _pickedImage = File(picked.path));
    }
  }

  void _saveCard() {
    if (_formKey.currentState!.validate()) {
      final card = CardModel(
        name: nameController.text.trim(),
        title: titleController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        website: websiteController.text.trim(),
      );

      context.read<CardBloc>().add(AddCardRequested(card));
      Navigator.pop(context);
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add New Card')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: GestureDetector(
                    onTap: _pickImage,
                    child: CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.grey.shade300,
                      backgroundImage:
                      _pickedImage != null ? FileImage(_pickedImage!) : null,
                      child: _pickedImage == null
                          ? const Icon(Icons.camera_alt, size: 40)
                          : null,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                CustomTextFormField(
                  controller: nameController,
                  hintText: 'Full Name',
                  validator: (val) =>
                  val!.isEmpty ? 'Please enter full name' : null,
                ),
                const SizedBox(height: 10),
                CustomTextFormField(
                  controller: titleController,
                  hintText: 'Job Title',
                ),
                const SizedBox(height: 10),
                CustomTextFormField(
                  controller: emailController,
                  hintText: "Email",
                  validator: (val) =>
                  val!.isEmpty ? 'Please enter email' : null,
                ),
                const SizedBox(height: 10),
                CustomTextFormField(
                  controller: phoneController,
                  hintText: 'Phone Number',
                ),
                const SizedBox(height: 10),
                CustomTextFormField(
                  controller: websiteController,
                  hintText: 'Website',
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  icon: const Icon(Icons.save),
                  label: const Text('Save Card'),
                  onPressed: _saveCard,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    backgroundColor: Colors.blueAccent,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
