



import 'package:flutter/material.dart';
import 'package:think_flash/model/flashcard_category.dart';
import 'package:think_flash/service/think_flash_service.dart';
import 'package:think_flash/ui/widgets/common/button.dart';
import 'package:think_flash/ui/widgets/common/section_heading.dart';

class CategoryForm extends StatefulWidget {
  const CategoryForm({super.key, this.flashcardCategory, required this.flashcardService});



  final FlashcardCategory? flashcardCategory;
  final ThinkFlashService flashcardService;
  @override
  State<CategoryForm> createState() => _CategoryFormState();
}

class _CategoryFormState extends State<CategoryForm> {


    final _formKey = GlobalKey<FormState>();

    TextEditingController categoryNameController = TextEditingController();

    String get title => widget.flashcardCategory == null ? "Create new category" : "Update category";

    String? categoryNameValidator(String? value){

      value = value ?? "";

      try {
        widget.flashcardService.createCategory(value);
      } catch (e) {
        return e.toString().substring(11);
      }

      return null;
    }

    void onSubmit(){
      if(_formKey.currentState!.validate()){
        Navigator.pop(context);
      }
    }

    void onCancel(){
      Navigator.pop(context);
    }

    @override
  void dispose() {
    categoryNameController.dispose();
    super.dispose();
  }

    @override
    void initState() {
      if(widget.flashcardCategory != null){
          categoryNameController.text = widget.flashcardCategory!.name;
      }
      super.initState();
    }

    @override
    Widget build(BuildContext context) {
      return Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeading(label: title),
            Form(
              key: _formKey,
              child: Column(
                  spacing: 20,
                  children: [
                      TextFormField(
                          controller: categoryNameController,
                          validator: (value) => categoryNameValidator(value),
                          decoration: InputDecoration(
                              label: Text("Category name")
                          ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        spacing: 10,
                        children: [
                          AppButton(onPressed: onCancel, label: "Cancel", buttonType: ButtonType.warning),
                          AppButton(onPressed: onSubmit, label: "Save", buttonType: ButtonType.primary),
                        ],
                      )
                  ],
              ),
            ),
          ],
        ),
      );
    }
}