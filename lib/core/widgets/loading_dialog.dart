import 'package:flutter/material.dart';

class LoadingDialog extends StatefulWidget {
  const LoadingDialog({
    required this.onAction,
    super.key,
    this.successMessage = 'Operation completed successfully',
    this.onSuccess,
    this.onError,
    this.buttonText,
  });
  final Future<void> Function() onAction;
  final String? successMessage;
  final VoidCallback? onSuccess;
  final VoidCallback? onError;
  final String? buttonText;

  @override
  State<LoadingDialog> createState() => _LoadingDialogState();
}

class _LoadingDialogState extends State<LoadingDialog> {
  bool _isLoading = true;
  bool _isSuccess = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _executeAction();
  }

  Future<void> _executeAction() async {
    try {
      await widget.onAction();
      if (mounted) {
        setState(() {
          _isLoading = false;
          _isSuccess = true;
        });
        widget.onSuccess?.call();

        if (widget.successMessage == null || widget.successMessage!.isEmpty) {
          Navigator.of(context).pop();
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _isSuccess = false;
          _errorMessage = e.toString();
        });
        widget.onError?.call();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isSuccess) return Container();
    return Dialog(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_isLoading)
              const SizedBox(
                height: 48,
                width: 48,
                child: CircularProgressIndicator(),
              )
            else if (_isSuccess)
              Icon(
                Icons.check_circle,
                size: 48,
                color: Theme.of(context).colorScheme.primary,
              )
            else
              Icon(
                Icons.error,
                size: 48,
                color: Theme.of(context).colorScheme.error,
              ),
            const SizedBox(height: 24),
            Text(
              _isLoading
                  ? 'Please wait...'
                  : _errorMessage ?? 'An error occurred. Please try again.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            if (!_isLoading &&
                !(_isSuccess &&
                    (widget.successMessage == null ||
                        widget.successMessage!.isEmpty))) ...[
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(widget.buttonText ?? 'Close'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// Helper function to show loading dialog
Future<void> showLoadingDialog({
  required BuildContext context,
  required Future<void> Function() onAction,
  String? successMessage,
  VoidCallback? onSuccess,
  VoidCallback? onError,
  String? buttonText,
}) async {
  await showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (context) => LoadingDialog(
      onAction: onAction,
      successMessage: successMessage,
      onSuccess: onSuccess,
      onError: onError,
      buttonText: buttonText,
    ),
  );
}
