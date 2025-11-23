import 'package:flutter/material.dart';

class appTextField extends StatelessWidget {
  final TextEditingController textEditingController;
  final TextInputType textInputType;
  final String hint ;
  final bool obscureText;
  final Color textColor;
  final IconData prefixIcon;
  final IconData? suffixIcon;
  final String? errorText;


  appTextField({
    required this.textEditingController,
    required this.prefixIcon,
    required this.hint,
    this.obscureText = false,
    this.textInputType = TextInputType.text,
    this.textColor = Colors.black,
    this.suffixIcon,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      readOnly: true,  // جعل العنصر فقط للقراءة
      onTap: (){ // هذه دالة لمعرفة هل ظغط على العنصر
        print('TextField Tabed ');
      },
      // textCapitalization: TextCapitalization.sentences, // عمل الحرف الاول كبير في الجملة
      textCapitalization: TextCapitalization.none,
      keyboardType: textInputType,
      maxLength: 45, // اقصى عدد من الحروف
      // buildCounter: (context, {required currentLength, required isFocused, required maxLength}) {
      //   // return null;  // لاخفاء العداد
      //   return Text('{$currentLength : 45}'); // لتغيير شكل العداد
      // },

      // minLines: 1,
      // maxLines: 2,  // سيتم كتابة سطرين ومن ثم سكرول

      // expands: true,  // اذا استخدمت الاتمدد يجب عمل هدول القيمتين نال
      // minLines: null,
      // maxLines: null,

      style: TextStyle(
          color: textColor
      ),

      // showCursor: false, // لاخفاء المؤشر

      onChanged: (value) {
        print('#$value');
      },

      obscureText: obscureText, // هذه الخاصية لجعل كلمات المرور عبارة عن نجمات اذا كانت ترو
      controller: textEditingController, // لجلب القيمة من التكست فيلد

      decoration: InputDecoration(
        // counterText: '', // لاخفاء العداد للاحرف
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey),
        hintMaxLines: 1,
        hintTextDirection: TextDirection.ltr,

        // labelText: 'Email',
        // labelStyle: TextStyle(color: Colors.grey),
        // floatingLabelBehavior: FloatingLabelBehavior.always, // خاصية بتخلي الليبل يضل ظاهر عند الظغط عليه يرتفع للاعلى
        // // floatingLabelBehavior: FloatingLabelBehavior.never, // خاصية بتزيل لالليبل عند الظغط عليه

        // fillColor: Colors.green.shade200,
        // filled: true,
        prefixIcon: Icon(prefixIcon),
        prefixIconColor: Colors.black,
        prefixText: 'ucas_',
        // نص ثايت في البداية دليل
        prefixStyle: TextStyle(color: Colors.grey),

        // prefix: Icon(Icons.abc),
        // prefix & prefixText لا يمكن ان يكونو مع بعض استخدم واحدة
        suffixIcon: Icon(suffixIcon),
        suffixIconColor: Colors.black,
        suffixText: '@gmail.com',
        // نص ثابت في النهاية دليل

        // enabled: false, // عمل العنص غير متاح
        enabled: true,

        // مسموح التعامل معه

        // disabledBorder: InputBorder.none, // لازالة كل الحدود

        // disabledBorder: UnderlineInputBorder(  // عمل خط اسفل العنصر بدل الحواف
        //   borderSide: BorderSide(
        //     color: Colors.green.shade500,
        //     width: 1,
        //   ),
        //   borderRadius: BorderRadius.circular(10), // عمل حواف للخط الذي اسفل النص
        // ),

        disabledBorder: getBorder(borderColor: Colors.green.shade500),
        enabledBorder: getBorder(),
        focusedBorder: getBorder(borderColor: Colors.blue.shade500),

        helperText: 'username@ucas.ps',
        // هو نص توضحي اسفل العنصر
        helperStyle: TextStyle(color: Colors.grey, fontSize: 12),
        helperMaxLines: 1,

        constraints: BoxConstraints( // لتحديد ابعاد الtextField
          minHeight: 0,
          maxHeight: 55,
        ),
        contentPadding: EdgeInsetsDirectional.only(
          start: 10 , // يجب الا يكون ايقونة في البداية
          top: 0 ,  // لتنصيص المحتوى في المنتصف العمودي
          bottom: 0,
        ),

        errorText: errorText,
        errorMaxLines: 1,
        errorBorder: getBorder(borderColor: Colors.red.shade300),
        focusedErrorBorder: getBorder(borderColor: Colors.red.shade800),

      ),
    );
  }

  OutlineInputBorder getBorder ({Color borderColor = Colors.grey}){
    return OutlineInputBorder(
      borderSide: BorderSide(
        width: .8,
        color: borderColor,
      ),
      borderRadius: BorderRadius.circular(15),
    );
  }

}
