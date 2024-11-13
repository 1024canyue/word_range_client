import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

class Toastification {
  BuildContext? context;
  Toastification({
    required BuildContext? context,
  });

  void showSuccess(String msg){
    toastification.show(
      context: context,
      style: ToastificationStyle.flatColored,
      type: ToastificationType.success,
      title: Text(msg),
      icon: const Icon(Icons.message),
      alignment: Alignment.bottomCenter,
      autoCloseDuration: const Duration(seconds: 3),
    );
  }

  void showInfo(String msg){
    toastification.show(
      context: context,
      style: ToastificationStyle.flatColored,
      type: ToastificationType.info,
      title: Text(msg),
      icon: const Icon(Icons.message),
      alignment: Alignment.bottomCenter,
      autoCloseDuration: const Duration(seconds: 2),
    );
  }

  void showWarning(String msg){
    toastification.show(
      context: context,
      style: ToastificationStyle.flatColored,
      type: ToastificationType.warning,
      title: Text(msg),
      icon: const Icon(Icons.warning),
      alignment: Alignment.bottomCenter,
      autoCloseDuration: const Duration(seconds: 2),
    );
  }

  void showError(String msg){
    toastification.show(
      context: context,
      style: ToastificationStyle.flatColored,
      type: ToastificationType.error,
      title: Text(msg),
      icon: const Icon(Icons.warning),
      alignment: Alignment.bottomCenter,
      autoCloseDuration: const Duration(seconds: 3),
    );
  }
}