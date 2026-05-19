import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:WealthVault/app/di/providers.dart';
import 'package:WealthVault/app/theme/app_theme.dart';
import 'package:WealthVault/core/widgets/common_widgets.dart';

// ─── KYC Upload Screen ────────────────────────────────────────────────────────

class KycUploadScreen extends ConsumerStatefulWidget {
  const KycUploadScreen({super.key});

  @override
  ConsumerState<KycUploadScreen> createState() => _KycUploadScreenState();
}

class _KycUploadScreenState extends ConsumerState<KycUploadScreen> {
  final _formKey = GlobalKey<FormState>();
  final _aadhaarNumberCtrl = TextEditingController();
  final _panNumberCtrl = TextEditingController();
  final _picker = ImagePicker();

  XFile? _aadhaarFront;
  XFile? _aadhaarBack;
  XFile? _pan;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _aadhaarNumberCtrl.dispose();
    _panNumberCtrl.dispose();
    super.dispose();
  }

  Future<void> _pick(_DocSlot slot) async {
    final source = await _showSourceSheet();
    if (source == null) return;
    final file = await _picker.pickImage(source: source, imageQuality: 85);
    if (file == null) return;
    setState(() {
      switch (slot) {
        case _DocSlot.aadhaarFront:
          _aadhaarFront = file;
        case _DocSlot.aadhaarBack:
          _aadhaarBack = file;
        case _DocSlot.pan:
          _pan = file;
      }
    });
  }

  Future<ImageSource?> _showSourceSheet() async {
    return showModalBottomSheet<ImageSource>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.grey300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(CupertinoIcons.camera),
              title: const Text('Take Photo'),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(CupertinoIcons.photo_on_rectangle),
              title: const Text('Choose from Gallery'),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_aadhaarFront == null || _aadhaarBack == null || _pan == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please upload all three documents')),
      );
      return;
    }

    setState(() => _isSubmitting = true);
    try {
      // Convert images to base64 strings for the API
      final frontBytes = await _aadhaarFront!.readAsBytes();
      final backBytes = await _aadhaarBack!.readAsBytes();
      final panBytes = await _pan!.readAsBytes();

      final frontB64 = base64Encode(frontBytes);
      final backB64 = base64Encode(backBytes);
      final panB64 = base64Encode(panBytes);

      await ref.read(kycAaRemoteDatasourceProvider).uploadKycDocuments(
            aadhaarFront: frontB64,
            aadhaarBack: backB64,
            pan: panB64,
            aadhaarNumber: _aadhaarNumberCtrl.text.trim(),
            panNumber: _panNumberCtrl.text.trim().toUpperCase(),
          );

      if (!mounted) return;
      ref.invalidate(kycStatusProvider);
      _showSuccessDialog();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Upload failed: ${e.toString()}'),
          backgroundColor: AppTheme.dangerColor,
        ),
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, color: AppTheme.successColor, size: 64),
            const SizedBox(height: 16),
            Text(
              'Documents Submitted!',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Your KYC documents are under review. We\'ll notify you once verified.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // close dialog
              Navigator.pop(context); // back to profile
            },
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('KYC Verification'), elevation: 0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _InfoBanner(
                icon: CupertinoIcons.shield_lefthalf_fill,
                message:
                    'Your documents are encrypted and stored securely. We comply with RBI KYC guidelines.',
              ),
              const SizedBox(height: 24),

              // ── Aadhaar Section ──────────────────────────────────────────
              _SectionHeader(title: 'Aadhaar Card'),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _DocUploadTile(
                      label: 'Front Side',
                      icon: CupertinoIcons.person_crop_rectangle,
                      file: _aadhaarFront,
                      onTap: () => _pick(_DocSlot.aadhaarFront),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _DocUploadTile(
                      label: 'Back Side',
                      icon: CupertinoIcons.rectangle,
                      file: _aadhaarBack,
                      onTap: () => _pick(_DocSlot.aadhaarBack),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _aadhaarNumberCtrl,
                keyboardType: TextInputType.number,
                maxLength: 12,
                decoration: const InputDecoration(
                  labelText: 'Aadhaar Number',
                  hintText: 'XXXX XXXX XXXX',
                  prefixIcon: Icon(CupertinoIcons.number),
                  counterText: '',
                ),
                validator: (v) {
                  if (v == null || v.trim().length != 12) {
                    return 'Enter valid 12-digit Aadhaar number';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 28),

              // ── PAN Section ──────────────────────────────────────────────
              _SectionHeader(title: 'PAN Card'),
              const SizedBox(height: 12),
              _DocUploadTile(
                label: 'PAN Card',
                icon: CupertinoIcons.creditcard,
                file: _pan,
                onTap: () => _pick(_DocSlot.pan),
                fullWidth: true,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _panNumberCtrl,
                textCapitalization: TextCapitalization.characters,
                maxLength: 10,
                decoration: const InputDecoration(
                  labelText: 'PAN Number',
                  hintText: 'ABCDE1234F',
                  prefixIcon: Icon(CupertinoIcons.creditcard),
                  counterText: '',
                ),
                validator: (v) {
                  if (v == null ||
                      !RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$')
                          .hasMatch(v.trim().toUpperCase())) {
                    return 'Enter valid PAN (e.g. ABCDE1234F)';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 32),

              // ── Submit ───────────────────────────────────────────────────
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: _isSubmitting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(CupertinoIcons.checkmark_shield),
                  label: Text(_isSubmitting ? 'Submitting...' : 'Submit for Verification'),
                  onPressed: _isSubmitting ? null : _submit,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── KYC Status Screen ────────────────────────────────────────────────────────

class KycStatusScreen extends ConsumerWidget {
  const KycStatusScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statusAsync = ref.watch(kycStatusProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('KYC Status'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(CupertinoIcons.refresh),
            onPressed: () => ref.invalidate(kycStatusProvider),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => ref.invalidate(kycStatusProvider),
        child: statusAsync.when(
          loading: () => const LoadingWidget(message: 'Fetching KYC status...'),
          error: (err, _) => ErrorMessageWidget(
            message: 'Failed to load KYC status',
            onRetry: () => ref.invalidate(kycStatusProvider),
          ),
          data: (data) => _KycStatusBody(data: data),
        ),
      ),
    );
  }
}

class _KycStatusBody extends StatelessWidget {
  final dynamic data;
  const _KycStatusBody({required this.data});

  String get _status {
    if (data is Map) {
      return (data['status'] ?? data['kyc_status'] ?? 'pending')
          .toString()
          .toLowerCase();
    }
    return data?.toString().toLowerCase() ?? 'pending';
  }

  String get _message {
    if (data is Map) {
      return data['message']?.toString() ?? _defaultMessage;
    }
    return _defaultMessage;
  }

  String get _defaultMessage {
    switch (_status) {
      case 'verified':
      case 'approved':
        return 'Your identity has been successfully verified. You have full access to all features.';
      case 'pending':
        return 'Your documents are under review. This usually takes 1–2 business days.';
      case 'rejected':
        return 'Your KYC was rejected. Please re-upload clear, valid documents.';
      case 'incomplete':
        return 'Some documents are missing. Please complete your KYC submission.';
      default:
        return 'Please complete your KYC to unlock all banking features.';
    }
  }

  @override
  Widget build(BuildContext context) {
    final config = _statusConfig(_status);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // ── Status Hero Card ─────────────────────────────────────────────
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: config.color.withOpacity(0.08),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: config.color.withOpacity(0.3)),
          ),
          child: Column(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: config.color.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(config.icon, color: config.color, size: 40),
              ),
              const SizedBox(height: 16),
              Text(
                config.label,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: config.color,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                _message,
                textAlign: TextAlign.center,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AppTheme.grey700),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // ── Detail Fields from API ───────────────────────────────────────
        if (data is Map) ...[
          WealthVaultCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Details', style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 12),
                ..._buildDetailRows(context, data as Map),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],

        // ── Steps Timeline ───────────────────────────────────────────────
        WealthVaultCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Verification Steps',
                  style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: 16),
              _KycStep(
                label: 'Documents Submitted',
                done: _status != 'not_started',
                active: _status == 'pending',
              ),
              _KycStep(
                label: 'Under Review',
                done: _status == 'verified' || _status == 'approved',
                active: _status == 'pending',
              ),
              _KycStep(
                label: 'Identity Verified',
                done: _status == 'verified' || _status == 'approved',
                active: false,
                isLast: true,
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // ── CTA ──────────────────────────────────────────────────────────
        if (_status == 'rejected' || _status == 'incomplete' || _status == 'not_started')
          Consumer(
            builder: (context, ref, _) => SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(CupertinoIcons.arrow_up_doc),
                label: Text(_status == 'rejected'
                    ? 'Re-upload Documents'
                    : 'Upload Documents'),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const KycUploadScreen()),
                ).then((_) => ref.invalidate(kycStatusProvider)),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ),
      ],
    );
  }

  List<Widget> _buildDetailRows(BuildContext context, Map data) {
    final skip = {'status', 'kyc_status', 'message'};
    final rows = <Widget>[];
    for (final entry in data.entries) {
      if (skip.contains(entry.key.toString())) continue;
      if (entry.value == null) continue;
      rows.add(_DetailRow(
        label: entry.key
            .toString()
            .replaceAll('_', ' ')
            .split(' ')
            .map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}')
            .join(' '),
        value: entry.value.toString(),
      ));
    }
    return rows;
  }

  _StatusConfig _statusConfig(String status) {
    switch (status) {
      case 'verified':
      case 'approved':
        return _StatusConfig(
          icon: CupertinoIcons.checkmark_shield_fill,
          color: AppTheme.successColor,
          label: 'KYC Verified',
        );
      case 'pending':
        return _StatusConfig(
          icon: CupertinoIcons.clock_fill,
          color: AppTheme.warningColor,
          label: 'Under Review',
        );
      case 'rejected':
        return _StatusConfig(
          icon: CupertinoIcons.xmark_shield_fill,
          color: AppTheme.dangerColor,
          label: 'KYC Rejected',
        );
      case 'incomplete':
        return _StatusConfig(
          icon: CupertinoIcons.exclamationmark_shield,
          color: AppTheme.infoColor,
          label: 'Incomplete',
        );
      default:
        return _StatusConfig(
          icon: CupertinoIcons.shield,
          color: AppTheme.grey500,
          label: 'Not Started',
        );
    }
  }
}

// ─── Private helpers ──────────────────────────────────────────────────────────

enum _DocSlot { aadhaarFront, aadhaarBack, pan }

class _StatusConfig {
  final IconData icon;
  final Color color;
  final String label;
  const _StatusConfig({required this.icon, required this.color, required this.label});
}

class _InfoBanner extends StatelessWidget {
  final IconData icon;
  final String message;
  const _InfoBanner({required this.icon, required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.infoColor.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.infoColor.withOpacity(0.25)),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.infoColor, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: AppTheme.infoColor),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title.toUpperCase(),
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w800,
        color: AppTheme.grey500,
        letterSpacing: 1.2,
      ),
    );
  }
}

class _DocUploadTile extends StatelessWidget {
  final String label;
  final IconData icon;
  final XFile? file;
  final VoidCallback onTap;
  final bool fullWidth;

  const _DocUploadTile({
    required this.label,
    required this.icon,
    required this.file,
    required this.onTap,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    final hasFile = file != null;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: fullWidth ? 120 : 110,
        decoration: BoxDecoration(
          color: hasFile
              ? AppTheme.successColor.withOpacity(0.06)
              : AppTheme.grey50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: hasFile ? AppTheme.successColor : AppTheme.grey300,
            width: hasFile ? 1.5 : 1,
          ),
        ),
        child: hasFile
            ? Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(11),
                    child: Image.file(
                      File(file!.path),
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 6,
                    right: 6,
                    child: Container(
                      padding: const EdgeInsets.all(3),
                      decoration: const BoxDecoration(
                        color: AppTheme.successColor,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.check, color: Colors.white, size: 12),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.45),
                        borderRadius: const BorderRadius.vertical(
                            bottom: Radius.circular(11)),
                      ),
                      child: Text(
                        label,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, color: AppTheme.grey400, size: 28),
                  const SizedBox(height: 8),
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.grey600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Tap to upload',
                    style: TextStyle(fontSize: 11, color: AppTheme.grey400),
                  ),
                ],
              ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: AppTheme.grey600),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppTheme.grey900,
                ),
          ),
        ],
      ),
    );
  }
}

class _KycStep extends StatelessWidget {
  final String label;
  final bool done;
  final bool active;
  final bool isLast;

  const _KycStep({
    required this.label,
    required this.done,
    required this.active,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = done
        ? AppTheme.successColor
        : active
            ? AppTheme.warningColor
            : AppTheme.grey300;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                shape: BoxShape.circle,
                border: Border.all(color: color, width: 2),
              ),
              child: Icon(
                done
                    ? CupertinoIcons.checkmark
                    : active
                        ? CupertinoIcons.clock
                        : CupertinoIcons.circle,
                size: 14,
                color: color,
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 28,
                color: done ? AppTheme.successColor : AppTheme.grey200,
              ),
          ],
        ),
        const SizedBox(width: 12),
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: done || active ? FontWeight.w600 : FontWeight.normal,
                  color: done
                      ? AppTheme.successColor
                      : active
                          ? AppTheme.grey900
                          : AppTheme.grey400,
                ),
          ),
        ),
      ],
    );
  }
}

// ─── AA Consent Screen ────────────────────────────────────────────────────────

class AaConsentScreen extends ConsumerStatefulWidget {
  const AaConsentScreen({super.key});

  @override
  ConsumerState<AaConsentScreen> createState() => _AaConsentScreenState();
}

class _AaConsentScreenState extends ConsumerState<AaConsentScreen> {
  bool _isRequesting = false;
  String? _consentId;
  // Polling timer handle
  int _pollCount = 0;
  static const _maxPolls = 20; // 20 × 3s = 60s max

  Future<void> _requestConsent() async {
    setState(() => _isRequesting = true);
    try {
      final result =
          await ref.read(kycAaRemoteDatasourceProvider).requestConsent();
      if (!mounted) return;
      final id = result is Map
          ? (result['consent_id'] ?? result['id'])?.toString()
          : result?.toString();
      if (id == null || id.isEmpty) throw Exception('No consent ID returned');
      setState(() => _consentId = id);
      _startPolling(id);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Failed to request consent: $e'),
        backgroundColor: AppTheme.dangerColor,
      ));
    } finally {
      if (mounted) setState(() => _isRequesting = false);
    }
  }

  void _startPolling(String consentId) {
    _pollCount = 0;
    _poll(consentId);
  }

  void _poll(String consentId) async {
    if (!mounted || _pollCount >= _maxPolls) return;
    _pollCount++;
    try {
      final result = await ref
          .read(kycAaRemoteDatasourceProvider)
          .getConsentStatus(consentId: consentId);
      if (!mounted) return;
      final status = result is Map
          ? (result['status'] ?? '').toString().toLowerCase()
          : result?.toString().toLowerCase() ?? '';
      if (status == 'approved' || status == 'active') {
        ref.invalidate(aaAccountsProvider);
        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const AaAccountsScreen()),
          );
        }
        return;
      }
      if (status == 'rejected' || status == 'expired') {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('Consent was rejected or expired. Please try again.'),
            backgroundColor: AppTheme.dangerColor,
          ));
          setState(() => _consentId = null);
        }
        return;
      }
    } catch (_) {}
    // Keep polling
    await Future.delayed(const Duration(seconds: 3));
    _poll(consentId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Link Bank Accounts'), elevation: 0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: _consentId == null
            ? _ConsentRequestView(
                isRequesting: _isRequesting,
                onRequest: _requestConsent,
              )
            : _ConsentPendingView(consentId: _consentId!),
      ),
    );
  }
}

class _ConsentRequestView extends StatelessWidget {
  final bool isRequesting;
  final VoidCallback onRequest;
  const _ConsentRequestView(
      {required this.isRequesting, required this.onRequest});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Hero illustration area
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 32),
          decoration: BoxDecoration(
            color: AppTheme.primaryColor.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(CupertinoIcons.link,
                    color: AppTheme.primaryColor, size: 40),
              ),
              const SizedBox(height: 16),
              Text(
                'Account Aggregator',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  'Securely link your bank accounts using RBI-regulated Account Aggregator framework.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppTheme.grey600),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 28),

        Text('What you\'re consenting to',
            style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 16),

        ...[
          (CupertinoIcons.eye, 'Read-only access',
              'We can only view your account data, never move funds.'),
          (CupertinoIcons.lock_shield, 'RBI regulated',
              'Data sharing governed by RBI\'s AA framework.'),
          (CupertinoIcons.calendar, 'Time-limited',
              'Consent is valid for 1 year and can be revoked anytime.'),
          (CupertinoIcons.building_2_fill, 'Multi-bank',
              'Link accounts from any AA-registered bank.'),
        ].map((item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(item.$1,
                        color: AppTheme.primaryColor, size: 18),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.$2,
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(color: AppTheme.grey900)),
                        const SizedBox(height: 2),
                        Text(item.$3,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: AppTheme.grey600)),
                      ],
                    ),
                  ),
                ],
              ),
            )),

        const SizedBox(height: 32),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            icon: isRequesting
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: Colors.white),
                  )
                : const Icon(CupertinoIcons.checkmark_shield),
            label:
                Text(isRequesting ? 'Requesting...' : 'Grant Consent & Link'),
            onPressed: isRequesting ? null : onRequest,
            style:
                ElevatedButton.styleFrom(padding: const EdgeInsets.all(16)),
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: Text(
            'By proceeding, you agree to share your financial data\nunder the AA framework.',
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: AppTheme.grey500),
          ),
        ),
      ],
    );
  }
}

class _ConsentPendingView extends StatelessWidget {
  final String consentId;
  const _ConsentPendingView({required this.consentId});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 40),
        const CircularProgressIndicator(),
        const SizedBox(height: 32),
        Text('Waiting for Consent Approval',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Text(
          'Please approve the consent request in your bank\'s app or the AA portal. This page will update automatically.',
          textAlign: TextAlign.center,
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: AppTheme.grey600),
        ),
        const SizedBox(height: 24),
        WealthVaultCard(
          child: _DetailRow(label: 'Consent ID', value: consentId),
        ),
        const SizedBox(height: 16),
        _InfoBanner(
          icon: CupertinoIcons.info_circle,
          message:
              'Polling for approval every 3 seconds. Do not close this screen.',
        ),
      ],
    );
  }
}

// ─── AA Accounts Screen ───────────────────────────────────────────────────────

class AaAccountsScreen extends ConsumerWidget {
  const AaAccountsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountsAsync = ref.watch(aaAccountsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Linked Accounts'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(CupertinoIcons.refresh),
            onPressed: () => ref.invalidate(aaAccountsProvider),
          ),
          IconButton(
            icon: const Icon(CupertinoIcons.plus),
            tooltip: 'Link more accounts',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AaConsentScreen()),
            ).then((_) => ref.invalidate(aaAccountsProvider)),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => ref.invalidate(aaAccountsProvider),
        child: accountsAsync.when(
          loading: () =>
              const LoadingWidget(message: 'Loading linked accounts...'),
          error: (err, _) => ErrorMessageWidget(
            message: 'Failed to load accounts',
            onRetry: () => ref.invalidate(aaAccountsProvider),
          ),
          data: (data) => _AaAccountsBody(data: data),
        ),
      ),
    );
  }
}

class _AaAccountsBody extends StatelessWidget {
  final dynamic data;
  const _AaAccountsBody({required this.data});

  List<Map<String, dynamic>> get _accounts {
    if (data is List) {
      return data
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
    }
    if (data is Map && data['accounts'] is List) {
      return (data['accounts'] as List)
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
    }
    return [];
  }

  @override
  Widget build(BuildContext context) {
    final accounts = _accounts;

    if (accounts.isEmpty) {
      return EmptyStateWidget(
        icon: CupertinoIcons.building_2_fill,
        title: 'No Linked Accounts',
        subtitle: 'Link your bank accounts via Account Aggregator to get started.',
        action: ElevatedButton.icon(
          icon: const Icon(CupertinoIcons.link),
          label: const Text('Link Accounts'),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AaConsentScreen()),
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _InfoBanner(
          icon: CupertinoIcons.checkmark_shield_fill,
          message:
              '${accounts.length} account${accounts.length > 1 ? 's' : ''} linked via Account Aggregator.',
        ),
        const SizedBox(height: 16),
        ...accounts.map((acc) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _AaAccountCard(account: acc),
            )),
      ],
    );
  }
}

class _AaAccountCard extends StatelessWidget {
  final Map<String, dynamic> account;
  const _AaAccountCard({required this.account});

  String get _accountId =>
      (account['account_id'] ?? account['id'] ?? '').toString();
  String get _bankName =>
      (account['bank_name'] ?? account['institution'] ?? 'Bank').toString();
  String get _accountType =>
      (account['account_type'] ?? account['type'] ?? 'Savings').toString();
  String get _maskedNumber {
    final num = (account['account_number'] ?? account['masked_account'] ?? '')
        .toString();
    if (num.length >= 4) return '•••• ${num.substring(num.length - 4)}';
    return num.isEmpty ? '•••• ••••' : num;
  }

  String get _balance {
    final b = account['balance'] ?? account['current_balance'];
    if (b == null) return '—';
    final d = double.tryParse(b.toString());
    if (d == null) return b.toString();
    return '₹${d.toStringAsFixed(2)}';
  }

  String get _status =>
      (account['status'] ?? account['link_status'] ?? 'active')
          .toString()
          .toLowerCase();

  @override
  Widget build(BuildContext context) {
    final isActive = _status == 'active' || _status == 'linked';
    final statusColor =
        isActive ? AppTheme.successColor : AppTheme.warningColor;

    return WealthVaultCard(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => AaTransactionsScreen(
            accountId: _accountId,
            bankName: _bankName,
            maskedNumber: _maskedNumber,
          ),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(CupertinoIcons.building_2_fill,
                    color: AppTheme.primaryColor, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_bankName,
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 2),
                    Text(
                      '$_accountType  $_maskedNumber',
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: AppTheme.grey600),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  isActive ? 'Linked' : _status,
                  style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: statusColor),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Divider(height: 1, color: AppTheme.grey100),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Balance',
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: AppTheme.grey500)),
                  const SizedBox(height: 2),
                  Text(_balance,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.bold)),
                ],
              ),
              Row(
                children: [
                  Text('View Transactions',
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: AppTheme.primaryColor)),
                  const SizedBox(width: 4),
                  const Icon(CupertinoIcons.chevron_right,
                      size: 14, color: AppTheme.primaryColor),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── AA Transactions Screen ───────────────────────────────────────────────────

class AaTransactionsScreen extends ConsumerWidget {
  final String accountId;
  final String bankName;
  final String maskedNumber;

  const AaTransactionsScreen({
    super.key,
    required this.accountId,
    required this.bankName,
    required this.maskedNumber,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final txAsync = ref.watch(aaTransactionsProvider(accountId));

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(bankName,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            Text(maskedNumber,
                style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppTheme.grey600)),
          ],
        ),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(CupertinoIcons.refresh),
            onPressed: () => ref.invalidate(aaTransactionsProvider(accountId)),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async =>
            ref.invalidate(aaTransactionsProvider(accountId)),
        child: txAsync.when(
          loading: () =>
              const LoadingWidget(message: 'Loading transactions...'),
          error: (err, _) => ErrorMessageWidget(
            message: 'Failed to load transactions',
            onRetry: () =>
                ref.invalidate(aaTransactionsProvider(accountId)),
          ),
          data: (data) => _AaTransactionsBody(data: data),
        ),
      ),
    );
  }
}

class _AaTransactionsBody extends StatelessWidget {
  final dynamic data;
  const _AaTransactionsBody({required this.data});

  List<Map<String, dynamic>> get _transactions {
    if (data is List) {
      return data
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
    }
    if (data is Map) {
      final list = data['transactions'] ?? data['data'];
      if (list is List) {
        return list
            .whereType<Map>()
            .map((e) => Map<String, dynamic>.from(e))
            .toList();
      }
    }
    return [];
  }

  @override
  Widget build(BuildContext context) {
    final txns = _transactions;

    if (txns.isEmpty) {
      return const EmptyStateWidget(
        icon: CupertinoIcons.doc_text,
        title: 'No Transactions',
        subtitle: 'No transaction history found for this account.',
      );
    }

    // Group by date
    final grouped = <String, List<Map<String, dynamic>>>{};
    for (final tx in txns) {
      final raw = tx['date'] ?? tx['transaction_date'] ?? tx['timestamp'] ?? '';
      final dateKey = raw.toString().split('T').first;
      grouped.putIfAbsent(dateKey, () => []).add(tx);
    }

    // Summary row
    double totalCredit = 0, totalDebit = 0;
    for (final tx in txns) {
      final amt =
          double.tryParse((tx['amount'] ?? '0').toString()) ?? 0;
      final type =
          (tx['type'] ?? tx['transaction_type'] ?? '').toString().toLowerCase();
      if (type.contains('credit') || type.contains('cr')) {
        totalCredit += amt;
      } else {
        totalDebit += amt;
      }
    }

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: _TxSummaryCard(
                credit: totalCredit, debit: totalDebit, count: txns.length),
          ),
        ),
        for (final entry in grouped.entries) ...[
          SliverToBoxAdapter(
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                _formatDateHeader(entry.key),
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.grey500,
                  letterSpacing: 0.8,
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, i) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _AaTxTile(tx: entry.value[i]),
                ),
                childCount: entry.value.length,
              ),
            ),
          ),
        ],
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }

  String _formatDateHeader(String dateStr) {
    if (dateStr.isEmpty) return 'Unknown Date';
    try {
      final d = DateTime.parse(dateStr);
      final months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];
      final now = DateTime.now();
      if (d.year == now.year && d.month == now.month && d.day == now.day) {
        return 'TODAY';
      }
      return '${d.day} ${months[d.month - 1]} ${d.year}';
    } catch (_) {
      return dateStr;
    }
  }
}

class _TxSummaryCard extends StatelessWidget {
  final double credit;
  final double debit;
  final int count;
  const _TxSummaryCard(
      {required this.credit, required this.debit, required this.count});

  @override
  Widget build(BuildContext context) {
    return WealthVaultCard(
      child: Row(
        children: [
          Expanded(
            child: _SummaryCell(
              label: 'Total Credit',
              value: '₹${credit.toStringAsFixed(0)}',
              color: AppTheme.successColor,
              icon: CupertinoIcons.arrow_down_circle_fill,
            ),
          ),
          Container(width: 1, height: 40, color: AppTheme.grey200),
          Expanded(
            child: _SummaryCell(
              label: 'Total Debit',
              value: '₹${debit.toStringAsFixed(0)}',
              color: AppTheme.dangerColor,
              icon: CupertinoIcons.arrow_up_circle_fill,
            ),
          ),
          Container(width: 1, height: 40, color: AppTheme.grey200),
          Expanded(
            child: _SummaryCell(
              label: 'Transactions',
              value: '$count',
              color: AppTheme.infoColor,
              icon: CupertinoIcons.list_bullet,
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryCell extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;
  const _SummaryCell(
      {required this.label,
      required this.value,
      required this.color,
      required this.icon});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(height: 4),
        Text(value,
            style: TextStyle(
                fontSize: 14, fontWeight: FontWeight.bold, color: color)),
        const SizedBox(height: 2),
        Text(label,
            style: const TextStyle(fontSize: 10, color: AppTheme.grey500)),
      ],
    );
  }
}

class _AaTxTile extends StatelessWidget {
  final Map<String, dynamic> tx;
  const _AaTxTile({required this.tx});

  String get _description =>
      (tx['description'] ?? tx['narration'] ?? tx['remarks'] ?? 'Transaction')
          .toString();

  String get _amount {
    final a = double.tryParse((tx['amount'] ?? '0').toString()) ?? 0;
    return '₹${a.toStringAsFixed(2)}';
  }

  bool get _isCredit {
    final type =
        (tx['type'] ?? tx['transaction_type'] ?? '').toString().toLowerCase();
    return type.contains('credit') || type.contains('cr');
  }

  String get _time {
    final raw =
        (tx['date'] ?? tx['transaction_date'] ?? tx['timestamp'] ?? '')
            .toString();
    if (raw.contains('T')) {
      final parts = raw.split('T');
      if (parts.length > 1) return parts[1].substring(0, 5);
    }
    return '';
  }

  String get _category =>
      (tx['category'] ?? tx['merchant_category'] ?? '').toString();

  @override
  Widget build(BuildContext context) {
    final color = _isCredit ? AppTheme.successColor : AppTheme.dangerColor;
    final icon = _isCredit
        ? CupertinoIcons.arrow_down_circle_fill
        : CupertinoIcons.arrow_up_circle_fill;

    return WealthVaultCard(
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _description,
                  style: Theme.of(context)
                      .textTheme
                      .labelMedium
                      ?.copyWith(fontWeight: FontWeight.w600),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (_category.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(_category,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: AppTheme.grey500)),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${_isCredit ? '+' : '-'}$_amount',
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: color),
              ),
              if (_time.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(_time,
                    style: const TextStyle(
                        fontSize: 11, color: AppTheme.grey400)),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
