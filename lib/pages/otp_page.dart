import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:womens_safety_app/app_theme.dart';
import 'package:womens_safety_app/pages/permission_page.dart';
import 'package:womens_safety_app/widgets/applink_widget.dart';
import 'package:womens_safety_app/widgets/infobanner_widget.dart';
import 'package:womens_safety_app/widgets/pagescaffold_widget.dart';
import 'package:womens_safety_app/widgets/primary_button_widget.dart';

void _showSnack(BuildContext context, String message){
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}

class OtpPage extends StatefulWidget {
  final bool showError;

  const new({
    super.key,
  this.showError = false, required String phoneNumber
  });

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  static const _length = 6;

  final _controller = List.generate(_length, (_) => TextEditingController());
  final _nodes = List.generate(_length, (_) => FocusNode());
  Timer? _timer;
  int _seconds = 30;
  late bool _hasError;

  @override
  void initState(){
    super.initState();
    _hasError = widget.showError;
    _startTimer();
  }

  @override
  void dispose(){
    _timer?.cancel();
    for(final c in _controller){
      c.dispose();
    }
    super.dispose();
  }

  void _startTimer(){
    _timer?.cancel();
    _seconds =30;
    _timer = Timer.periodic(const Duration(seconds: 1), (t){
      if (!mounted) return;
      setState(() {
        if (_seconds > 0) _seconds--;
        if (_seconds == 0) t.cancel();
      });
    });
  }

  String get _code => _controller.map((c) => c.text).join();

  void _onChanged(int index, String value){
    if (_hasError) setState(() => _hasError =false);
    if(value.isNotEmpty && index < _length -1){
      _nodes[index +1].requestFocus();
    }else if (value.isEmpty && index >0){
      _nodes[index -1].requestFocus();
    }
  }

void _verify() {
  if (_code.length == _length) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const PermissionPage(),
      ),
    );
  } else {
    setState(() => _hasError = true);
    _showSnack(context, 'Please enter all 6 digits.');
  }
}

  OutlineInputBorder _box(Color color, double width) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: BorderSide(color: color, width: width),
  );

  @override
  Widget build(BuildContext context) {
    final timeText = '00:${_seconds.toString().padLeft(2, '0')}';

  
    return Pagescaffold(
      title: 'Verify your number',
      subtitle: 'Enter the 6-digit code sent to +977 98XXXXXXXX',
      bottom: Column(
        children: [
        PrimaryButtonWidget(label: 'Verify', onPressed: _verify),
        const SizedBox(height: 8,),
        if (_hasError)
        ApplinkWidget(
          label: 'Resend Code', 
          onTap: () => setState(_startTimer),
          )
          else
          ApplinkWidget(label: 'Change phone number', 
          onTap: () => Navigator.pop(context),
          )
      ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(_length, (i){
              return SizedBox(
                width: 48,
                height: 58,
                child: TextField(
                  controller: _controller[i],
                  focusNode: _nodes[i],
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(1),
                  ],
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                  onChanged: (v) => _onChanged(i, v),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: EdgeInsets.zero,
                    enabledBorder: _box(
                      _hasError? AppColors.red : AppColors.border,
                      _hasError ? 2 : 1.2,
                      ),
                      focusedBorder: _box(_hasError? AppColors.red: AppColors.purple,2),
                  ),
                )
              );
            }),
          ),
          const SizedBox(height: 12,),
          if (_hasError)...[
            const InfobannerWidget(
              text: 'The code is not correct. Please try again.',
              background: AppColors.redLight,
              foreground: AppColors.redDark,
            ),
            const SizedBox(height: 12,),
            // show this only when the phone is really ofline

            const InfobannerWidget(
              text: 'No internet. Your alert will be sent by SMS instead.',
              background: AppColors.amberLight,
              foreground: AppColors.amberText,
            ),
          ]else if (_seconds > 0)
          Text('Resend code in $timeText', style: AppText.small)
          else 
          ApplinkWidget(
            label: 'Resend code', 
            onTap: () => setState(_startTimer),
            ),
        ],
      ),
    );
  }
}