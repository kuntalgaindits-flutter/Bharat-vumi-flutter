import 'package:bharat_bhumi/features/auth_module/model/auth_model.dart';
import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:bharat_bhumi/core/constants/app_colors.dart';

// ─────────────────────────────────────────────────────────────────────────────
// LAUNCHERS
// ─────────────────────────────────────────────────────────────────────────────

void showEditProfileSheet(BuildContext context, {required LoggedInUser user}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => EditProfileSheet(user: user),
  );
}

void showAddressesSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const AddressesSheet(),
  );
}

void showPaymentMethodsSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const PaymentMethodsSheet(),
  );
}

void showNotificationsSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const NotificationsSheet(),
  );
}

void showHelpSupportSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const HelpSupportSheet(),
  );
}

void showPrivacyPolicySheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const PrivacyPolicySheet(),
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// SHARED HELPER EXTENSIONS
// ─────────────────────────────────────────────────────────────────────────────

extension _DarkHelpers on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
  Color get sheetBg => isDark ? AppColors.darkSurface2 : AppColors.white;
  Color get titleColor =>
      isDark ? AppColors.darkPrimaryText : const Color(0xff002140);
  Color get subtitleColor =>
      isDark ? AppColors.darkSecondaryText : const Color(0xff435B71);
  Color get handleColor => isDark ? AppColors.darkDivider : AppColors.gray7;
  Color get cardBg => isDark ? AppColors.darkSurface3 : AppColors.gray3;
  Color get cardBorder =>
      isDark ? AppColors.darkBorder : AppColors.leafGreen.withOpacity(0.12);
  Color get closeBtnBg => isDark ? AppColors.darkSurface1 : AppColors.gray3;
  Color get activeGreen =>
      isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
  Color get inputFill => isDark ? AppColors.darkSurface3 : AppColors.gray3;
  Color get inputHint => isDark ? AppColors.darkDisabledText : AppColors.gray7;
  Color get inputText =>
      isDark ? AppColors.darkPrimaryText : const Color(0xff002140);
  Color get dividerColor =>
      isDark ? AppColors.darkDivider : AppColors.leafGreen.withOpacity(0.1);
}

// ─────────────────────────────────────────────────────────────────────────────
// SHARED WIDGETS
// ─────────────────────────────────────────────────────────────────────────────

class _SheetContainer extends StatelessWidget {
  final Widget child;
  final double maxHeightFactor;

  const _SheetContainer({required this.child, this.maxHeightFactor = 0.92});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * maxHeightFactor,
      ),
      decoration: BoxDecoration(
        color: context.sheetBg,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: child,
    );
  }
}

class _SheetHandle extends StatelessWidget {
  const _SheetHandle();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 40,
        height: 4,
        margin: const EdgeInsets.only(top: 12, bottom: 4),
        decoration: BoxDecoration(
          color: context.handleColor,
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }
}

class _SheetHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onClose;

  const _SheetHeader({required this.title, this.onClose});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 8, 0),
      child: Row(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: context.titleColor,
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: onClose ?? () => Navigator.pop(context),
            icon: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: context.closeBtnBg,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.close, size: 18, color: context.subtitleColor),
            ),
          ),
        ],
      ),
    );
  }
}

class _AppTextField extends StatelessWidget {
  final String label;
  final String? hint;
  final TextEditingController? controller;
  final IconData? prefixIcon;
  final TextInputType keyboardType;
  final int maxLines;
  final bool readOnly;

  const _AppTextField({
    required this.label,
    this.hint,
    this.controller,
    this.prefixIcon,
    this.keyboardType = TextInputType.text,
    this.maxLines = 1,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: context.subtitleColor,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          readOnly: readOnly,
          style: TextStyle(
            fontSize: 15,
            color: context.inputText,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: context.inputHint,
              fontSize: 14,
              fontWeight: FontWeight.normal,
            ),
            prefixIcon: prefixIcon != null
                ? Icon(prefixIcon, size: 20, color: context.activeGreen)
                : null,
            filled: true,
            fillColor: context.inputFill,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: context.activeGreen.withOpacity(0.5),
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool isLoading;

  const _PrimaryButton({
    required this.label,
    required this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: context.activeGreen,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 0,
        ),
        child: isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
      ),
    );
  }
}

/// A card box that auto-adapts to dark/light mode.
class _CardBox extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  const _CardBox({required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.cardBorder, width: 1.5),
      ),
      child: child,
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: context.subtitleColor,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// 1. EDIT PROFILE SHEET
// ─────────────────────────────────────────────────────────────────────────────

class EditProfileSheet extends StatefulWidget {
  final LoggedInUser user;
  const EditProfileSheet({super.key, required this.user});

  @override
  State<EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<EditProfileSheet> {
  late final TextEditingController _name;
  late final TextEditingController _email;
  late final TextEditingController _mobile;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.user.name ?? '');
    _email = TextEditingController(text: widget.user.email ?? '');
    _mobile = TextEditingController(text: widget.user.mobile ?? '');
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _mobile.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: _SheetContainer(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const _SheetHandle(),
            _SheetHeader(title: 'Edit Profile'),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Column(
                  children: [
                    // Avatar
                    Center(
                      child: Stack(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: context.activeGreen.withOpacity(0.3),
                                width: 3,
                              ),
                            ),
                            child: CircleAvatar(
                              radius: 44,
                              backgroundColor: context.cardBg,
                              backgroundImage: const AssetImage(
                                'assets/images/user-avatar.png',
                              ),
                              child: Icon(
                                Icons.person,
                                size: 40,
                                color: context.activeGreen.withOpacity(0.3),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.all(7),
                              decoration: BoxDecoration(
                                color: context.activeGreen,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: context.sheetBg,
                                  width: 2,
                                ),
                              ),
                              child: const Icon(
                                Ionicons.camera,
                                size: 14,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    _AppTextField(
                      label: 'Full Name',
                      hint: 'Enter your name',
                      controller: _name,
                      prefixIcon: Ionicons.person_outline,
                    ),
                    const SizedBox(height: 16),
                    _AppTextField(
                      label: 'Email Address',
                      hint: 'Enter your email',
                      controller: _email,
                      prefixIcon: Ionicons.mail_outline,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),
                    _AppTextField(
                      label: 'Mobile Number',
                      hint: 'Enter your mobile number',
                      controller: _mobile,
                      prefixIcon: Ionicons.call_outline,
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 28),
                    _PrimaryButton(
                      label: 'Save Changes',
                      onTap: () => Navigator.pop(context),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// 2. ADDRESSES SHEET
// ─────────────────────────────────────────────────────────────────────────────

class AddressesSheet extends StatefulWidget {
  const AddressesSheet({super.key});

  @override
  State<AddressesSheet> createState() => _AddressesSheetState();
}

class _AddressesSheetState extends State<AddressesSheet> {
  int _selected = 0;
  bool _showAddForm = false;

  final List<_Address> _addresses = [
    _Address(
      label: 'Home',
      icon: Ionicons.home_outline,
      line1: '42, Green Valley Society',
      line2: 'Sector 18, Noida, UP – 201301',
    ),
    _Address(
      label: 'Work',
      icon: Ionicons.briefcase_outline,
      line1: 'Plot 9, Tech Park, Floor 3',
      line2: 'Cyber City, Gurugram, HR – 122002',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return _SheetContainer(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _SheetHandle(),
          _SheetHeader(title: 'My Addresses'),
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Column(
                children: [
                  if (!_showAddForm) ...[
                    ..._addresses.asMap().entries.map(
                      (e) => _AddressCard(
                        address: e.value,
                        isSelected: _selected == e.key,
                        onTap: () => setState(() => _selected = e.key),
                        onEdit: () => setState(() => _showAddForm = true),
                        onDelete: () =>
                            setState(() => _addresses.removeAt(e.key)),
                      ),
                    ),
                    const SizedBox(height: 12),
                    InkWell(
                      onTap: () => setState(() => _showAddForm = true),
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: context.activeGreen.withOpacity(0.4),
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Ionicons.add_circle_outline,
                              color: context.activeGreen,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Add New Address',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: context.activeGreen,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    _PrimaryButton(
                      label: 'Confirm Address',
                      onTap: () => Navigator.pop(context),
                    ),
                  ] else ...[
                    _AddAddressForm(
                      onCancel: () => setState(() => _showAddForm = false),
                      onSave: (a) => setState(() {
                        _addresses.add(a);
                        _showAddForm = false;
                      }),
                    ),
                  ],
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Address {
  final String label;
  final IconData icon;
  final String line1;
  final String line2;
  const _Address({
    required this.label,
    required this.icon,
    required this.line1,
    required this.line2,
  });
}

class _AddressCard extends StatelessWidget {
  final _Address address;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _AddressCard({
    required this.address,
    required this.isSelected,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final activeGreen = context.activeGreen;
    final unselectedBg = context.cardBg;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? activeGreen.withOpacity(0.06) : unselectedBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? activeGreen.withOpacity(0.5)
                : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isSelected
                    ? activeGreen.withOpacity(0.12)
                    : context.isDark
                    ? AppColors.darkSurface2
                    : Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                address.icon,
                size: 20,
                color: isSelected ? activeGreen : context.subtitleColor,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        address.label,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: isSelected ? activeGreen : context.titleColor,
                        ),
                      ),
                      if (isSelected) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: activeGreen,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            'Default',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    address.line1,
                    style: TextStyle(
                      fontSize: 13,
                      color: context.subtitleColor,
                    ),
                  ),
                  Text(
                    address.line2,
                    style: TextStyle(
                      fontSize: 13,
                      color: context.subtitleColor,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                GestureDetector(
                  onTap: onEdit,
                  child: Icon(
                    Ionicons.create_outline,
                    size: 18,
                    color: context.activeGreen,
                  ),
                ),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: onDelete,
                  child: Icon(
                    Ionicons.trash_outline,
                    size: 18,
                    color: context.isDark
                        ? AppColors.darkError
                        : Colors.red.shade300,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AddAddressForm extends StatefulWidget {
  final VoidCallback onCancel;
  final ValueChanged<_Address> onSave;
  const _AddAddressForm({required this.onCancel, required this.onSave});

  @override
  State<_AddAddressForm> createState() => _AddAddressFormState();
}

class _AddAddressFormState extends State<_AddAddressForm> {
  final _line1 = TextEditingController();
  final _line2 = TextEditingController();
  final _city = TextEditingController();
  final _pincode = TextEditingController();
  String _type = 'Home';

  @override
  void dispose() {
    _line1.dispose();
    _line2.dispose();
    _city.dispose();
    _pincode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            GestureDetector(
              onTap: widget.onCancel,
              child: Icon(
                Ionicons.arrow_back_outline,
                color: context.activeGreen,
                size: 22,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              'New Address',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: context.titleColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          children: ['Home', 'Work', 'Other'].map((type) {
            final active = _type == type;
            return GestureDetector(
              onTap: () => setState(() => _type = type),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                margin: const EdgeInsets.only(right: 10),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: active ? context.activeGreen : context.cardBg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  type,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: active ? Colors.white : context.subtitleColor,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
        _AppTextField(
          label: 'Address Line 1',
          hint: 'House / Flat / Plot no.',
          controller: _line1,
          prefixIcon: Ionicons.location_outline,
        ),
        const SizedBox(height: 14),
        _AppTextField(
          label: 'Address Line 2',
          hint: 'Street, Locality',
          controller: _line2,
          prefixIcon: Ionicons.map_outline,
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _AppTextField(
                label: 'City',
                hint: 'City',
                controller: _city,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _AppTextField(
                label: 'Pincode',
                hint: '000000',
                controller: _pincode,
                keyboardType: TextInputType.number,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        _PrimaryButton(
          label: 'Save Address',
          onTap: () => widget.onSave(
            _Address(
              label: _type,
              icon: _type == 'Home'
                  ? Ionicons.home_outline
                  : _type == 'Work'
                  ? Ionicons.briefcase_outline
                  : Ionicons.location_outline,
              line1: _line1.text,
              line2: '${_city.text} – ${_pincode.text}',
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// 3. PAYMENT METHODS SHEET
// ─────────────────────────────────────────────────────────────────────────────

class PaymentMethodsSheet extends StatefulWidget {
  const PaymentMethodsSheet({super.key});

  @override
  State<PaymentMethodsSheet> createState() => _PaymentMethodsSheetState();
}

class _PaymentMethodsSheetState extends State<PaymentMethodsSheet> {
  int _selected = 0;
  bool _showAddCard = false;

  final List<_PaymentMethod> _methods = [
    _PaymentMethod(
      type: _CardType.visa,
      label: 'VISA',
      number: '•••• •••• •••• 4242',
      expiry: '08 / 26',
      holder: 'Rahul Sharma',
    ),
    _PaymentMethod(
      type: _CardType.upi,
      label: 'UPI',
      number: 'rahul@okicici',
      expiry: '',
      holder: '',
    ),
    _PaymentMethod(
      type: _CardType.cod,
      label: 'Cash on Delivery',
      number: 'Pay when your order arrives',
      expiry: '',
      holder: '',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return _SheetContainer(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _SheetHandle(),
          _SheetHeader(title: 'Payment Methods'),
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Column(
                children: [
                  if (!_showAddCard) ...[
                    ..._methods.asMap().entries.map(
                      (e) => _PaymentCard(
                        method: e.value,
                        isSelected: _selected == e.key,
                        onTap: () => setState(() => _selected = e.key),
                      ),
                    ),
                    const SizedBox(height: 12),
                    InkWell(
                      onTap: () => setState(() => _showAddCard = true),
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: context.activeGreen.withOpacity(0.4),
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Ionicons.card_outline,
                              color: context.activeGreen,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Add New Card',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: context.activeGreen,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    _PrimaryButton(
                      label: 'Confirm Payment Method',
                      onTap: () => Navigator.pop(context),
                    ),
                  ] else ...[
                    _AddCardForm(
                      onCancel: () => setState(() => _showAddCard = false),
                      onSave: () => setState(() => _showAddCard = false),
                    ),
                  ],
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

enum _CardType { visa, mastercard, upi, cod }

class _PaymentMethod {
  final _CardType type;
  final String label;
  final String number;
  final String expiry;
  final String holder;
  const _PaymentMethod({
    required this.type,
    required this.label,
    required this.number,
    required this.expiry,
    required this.holder,
  });
}

class _PaymentCard extends StatelessWidget {
  final _PaymentMethod method;
  final bool isSelected;
  final VoidCallback onTap;

  const _PaymentCard({
    required this.method,
    required this.isSelected,
    required this.onTap,
  });

  IconData get _icon {
    switch (method.type) {
      case _CardType.visa:
      case _CardType.mastercard:
        return Ionicons.card_outline;
      case _CardType.upi:
        return Ionicons.phone_portrait_outline;
      case _CardType.cod:
        return Ionicons.cash_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeGreen = context.activeGreen;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? activeGreen.withOpacity(0.06) : context.cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? activeGreen.withOpacity(0.5)
                : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: isSelected
                    ? activeGreen.withOpacity(0.12)
                    : context.isDark
                    ? AppColors.darkSurface2
                    : Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _icon,
                size: 22,
                color: isSelected ? activeGreen : context.subtitleColor,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    method.label,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? activeGreen : context.titleColor,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    method.number,
                    style: TextStyle(
                      fontSize: 13,
                      color: context.subtitleColor,
                    ),
                  ),
                  if (method.expiry.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      'Expires ${method.expiry}',
                      style: TextStyle(
                        fontSize: 12,
                        color: context.subtitleColor,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? activeGreen : Colors.transparent,
                border: Border.all(
                  color: isSelected ? activeGreen : context.handleColor,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? const Icon(Icons.check, size: 13, color: Colors.white)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

class _AddCardForm extends StatefulWidget {
  final VoidCallback onCancel;
  final VoidCallback onSave;
  const _AddCardForm({required this.onCancel, required this.onSave});

  @override
  State<_AddCardForm> createState() => _AddCardFormState();
}

class _AddCardFormState extends State<_AddCardForm> {
  final _number = TextEditingController();
  final _name = TextEditingController();
  final _expiry = TextEditingController();
  final _cvv = TextEditingController();

  @override
  void dispose() {
    _number.dispose();
    _name.dispose();
    _expiry.dispose();
    _cvv.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            GestureDetector(
              onTap: widget.onCancel,
              child: Icon(
                Ionicons.arrow_back_outline,
                color: context.activeGreen,
                size: 22,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              'Add New Card',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: context.titleColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        _AppTextField(
          label: 'Card Number',
          hint: '0000 0000 0000 0000',
          controller: _number,
          prefixIcon: Ionicons.card_outline,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 14),
        _AppTextField(
          label: 'Card Holder Name',
          hint: 'Name on card',
          controller: _name,
          prefixIcon: Ionicons.person_outline,
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _AppTextField(
                label: 'Expiry Date',
                hint: 'MM / YY',
                controller: _expiry,
                keyboardType: TextInputType.number,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _AppTextField(
                label: 'CVV',
                hint: '•••',
                controller: _cvv,
                keyboardType: TextInputType.number,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Icon(
              Ionicons.lock_closed_outline,
              size: 14,
              color: context.subtitleColor,
            ),
            const SizedBox(width: 6),
            Text(
              'Your card info is encrypted and secure',
              style: TextStyle(fontSize: 12, color: context.subtitleColor),
            ),
          ],
        ),
        const SizedBox(height: 24),
        _PrimaryButton(label: 'Add Card', onTap: widget.onSave),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// 4. NOTIFICATIONS SHEET
// ─────────────────────────────────────────────────────────────────────────────

class _NotifToggle {
  final IconData icon;
  final String title;
  final String subtitle;
  bool enabled;
  _NotifToggle({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.enabled = true,
  });
}

class NotificationsSheet extends StatefulWidget {
  const NotificationsSheet({super.key});

  @override
  State<NotificationsSheet> createState() => _NotificationsSheetState();
}

class _NotificationsSheetState extends State<NotificationsSheet> {
  final List<_NotifToggle> _orderToggles = [
    _NotifToggle(
      icon: Ionicons.bag_handle_outline,
      title: 'Order Updates',
      subtitle: 'Shipping, delivery & status changes',
      enabled: true,
    ),
    _NotifToggle(
      icon: Ionicons.return_down_back_outline,
      title: 'Returns & Refunds',
      subtitle: 'Updates on your return requests',
      enabled: true,
    ),
  ];

  final List<_NotifToggle> _marketingToggles = [
    _NotifToggle(
      icon: Ionicons.pricetag_outline,
      title: 'Offers & Deals',
      subtitle: 'Exclusive discounts and flash sales',
      enabled: false,
    ),
    _NotifToggle(
      icon: Ionicons.leaf_outline,
      title: 'New Arrivals',
      subtitle: 'Fresh plants and seasonal collections',
      enabled: true,
    ),
    _NotifToggle(
      icon: Ionicons.gift_outline,
      title: 'Rewards',
      subtitle: 'Points earned, redeemed or expiring',
      enabled: true,
    ),
  ];

  final List<_NotifToggle> _appToggles = [
    _NotifToggle(
      icon: Ionicons.chatbubble_outline,
      title: 'App Reminders',
      subtitle: 'Cart reminders and wishlist alerts',
      enabled: false,
    ),
    _NotifToggle(
      icon: Ionicons.mail_outline,
      title: 'Email Notifications',
      subtitle: 'Weekly digest and account updates',
      enabled: true,
    ),
  ];

  Widget _buildToggleRow(
    _NotifToggle item,
    int index,
    List<_NotifToggle> list,
  ) {
    final activeGreen = context.activeGreen;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: item.enabled
                  ? activeGreen.withOpacity(0.1)
                  : context.cardBg,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(
              item.icon,
              size: 19,
              color: item.enabled ? activeGreen : context.subtitleColor,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: context.titleColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.subtitle,
                  style: TextStyle(fontSize: 12, color: context.subtitleColor),
                ),
              ],
            ),
          ),
          Switch.adaptive(
            value: item.enabled,
            onChanged: (v) => setState(() => list[index].enabled = v),
            activeColor: activeGreen,
            activeTrackColor: activeGreen.withOpacity(0.25),
            inactiveThumbColor: context.isDark
                ? AppColors.darkSecondaryText
                : AppColors.gray7,
            inactiveTrackColor: context.isDark
                ? AppColors.darkSurface1
                : AppColors.gray3,
          ),
        ],
      ),
    );
  }

  Widget _buildGroup(String label, List<_NotifToggle> list) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionLabel(label),
        _CardBox(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Column(
            children: list.asMap().entries.map((e) {
              final isLast = e.key == list.length - 1;
              return Column(
                children: [
                  _buildToggleRow(e.value, e.key, list),
                  if (!isLast) Divider(height: 1, color: context.dividerColor),
                ],
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return _SheetContainer(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _SheetHandle(),
          _SheetHeader(title: 'Notifications'),
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildGroup('ORDERS', _orderToggles),
                  _buildGroup('PROMOTIONS', _marketingToggles),
                  _buildGroup('APP', _appToggles),
                  _PrimaryButton(
                    label: 'Save Preferences',
                    onTap: () => Navigator.pop(context),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// 5. HELP & SUPPORT SHEET
// ─────────────────────────────────────────────────────────────────────────────

class _FaqItem {
  final String question;
  final String answer;
  bool expanded;
  _FaqItem({
    required this.question,
    required this.answer,
    this.expanded = false,
  });
}

class HelpSupportSheet extends StatefulWidget {
  const HelpSupportSheet({super.key});

  @override
  State<HelpSupportSheet> createState() => _HelpSupportSheetState();
}

class _HelpSupportSheetState extends State<HelpSupportSheet> {
  final List<_FaqItem> _faqs = [
    _FaqItem(
      question: 'How do I track my order?',
      answer:
          'Go to Orders in your profile, tap on the order you want to track, and you\'ll see real-time shipping updates along with the expected delivery date.',
    ),
    _FaqItem(
      question: 'What is the return policy?',
      answer:
          'We accept returns within 7 days of delivery for damaged or incorrect items. Live plants may not be eligible for returns unless they arrive damaged.',
    ),
    _FaqItem(
      question: 'How do I care for my plants after delivery?',
      answer:
          'Each plant comes with a care card. Generally, water within 24 hours of arrival, place in indirect sunlight for the first week, and avoid repotting immediately.',
    ),
    _FaqItem(
      question: 'Can I change my delivery address?',
      answer:
          'You can update the delivery address before the order is shipped. Once shipped, address changes are not possible. Contact support immediately if needed.',
    ),
    _FaqItem(
      question: 'How long does delivery take?',
      answer:
          'Standard delivery is 3–5 business days. Express delivery (1–2 days) is available for select pin codes. Live plants are always shipped with priority handling.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return _SheetContainer(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _SheetHandle(),
          _SheetHeader(title: 'Help & Support'),
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _ContactAction(
                          icon: Ionicons.chatbubble_ellipses_outline,
                          label: 'Live Chat',
                          subtitle: 'Avg. reply 2 min',
                          onTap: () {},
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _ContactAction(
                          icon: Ionicons.call_outline,
                          label: 'Call Us',
                          subtitle: '9 AM – 6 PM',
                          onTap: () {},
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _ContactAction(
                          icon: Ionicons.mail_outline,
                          label: 'Email',
                          subtitle: 'Within 24 hrs',
                          onTap: () {},
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const _SectionLabel('FREQUENTLY ASKED'),
                  ..._faqs.asMap().entries.map(
                    (e) => _FaqTile(
                      item: e.value,
                      onToggle: () =>
                          setState(() => e.value.expanded = !e.value.expanded),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _CardBox(
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: context.activeGreen.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Ionicons.help_buoy_outline,
                            color: context.activeGreen,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Still need help?',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: context.titleColor,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Raise a ticket and we\'ll get back to you',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: context.subtitleColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 15,
                          color: context.activeGreen,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final VoidCallback onTap;

  const _ContactAction({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        decoration: BoxDecoration(
          color: context.activeGreen.withOpacity(0.06),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: context.activeGreen.withOpacity(0.2),
            width: 1.5,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: context.activeGreen, size: 22),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: context.titleColor,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: TextStyle(fontSize: 10, color: context.subtitleColor),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _FaqTile extends StatelessWidget {
  final _FaqItem item;
  final VoidCallback onToggle;

  const _FaqTile({required this.item, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    final activeGreen = context.activeGreen;

    return GestureDetector(
      onTap: onToggle,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: item.expanded ? activeGreen.withOpacity(0.05) : context.cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: item.expanded
                ? activeGreen.withOpacity(0.35)
                : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    item.question,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: item.expanded ? activeGreen : context.titleColor,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                AnimatedRotation(
                  turns: item.expanded ? 0.5 : 0,
                  duration: const Duration(milliseconds: 220),
                  child: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: item.expanded ? activeGreen : context.subtitleColor,
                  ),
                ),
              ],
            ),
            AnimatedCrossFade(
              firstChild: const SizedBox.shrink(),
              secondChild: Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(
                  item.answer,
                  style: TextStyle(
                    fontSize: 13,
                    color: context.subtitleColor,
                    height: 1.5,
                  ),
                ),
              ),
              crossFadeState: item.expanded
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 220),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// 6. PRIVACY POLICY SHEET
// ─────────────────────────────────────────────────────────────────────────────

class _PolicySection {
  final IconData icon;
  final String title;
  final String body;
  const _PolicySection({
    required this.icon,
    required this.title,
    required this.body,
  });
}

class PrivacyPolicySheet extends StatelessWidget {
  const PrivacyPolicySheet({super.key});

  static const _sections = [
    _PolicySection(
      icon: Ionicons.information_circle_outline,
      title: 'Information We Collect',
      body:
          'We collect information you provide when creating an account, placing orders, or contacting support — including your name, email, mobile number, and delivery addresses. We also collect device and usage data to improve your experience.',
    ),
    _PolicySection(
      icon: Ionicons.settings_outline,
      title: 'How We Use Your Data',
      body:
          'Your data is used to process orders, personalise recommendations, send transactional notifications, and improve our services. We do not sell your personal information to third parties.',
    ),
    _PolicySection(
      icon: Ionicons.shield_checkmark_outline,
      title: 'Data Security',
      body:
          'We use industry-standard encryption (TLS/SSL) for all data in transit. Payment information is processed through PCI-DSS compliant gateways and is never stored on our servers.',
    ),
    _PolicySection(
      icon: Ionicons.people_outline,
      title: 'Third-Party Sharing',
      body:
          'We share your data only with trusted partners necessary to fulfil your orders — such as logistics providers and payment processors — under strict confidentiality agreements.',
    ),
    _PolicySection(
      icon: Ionicons.document_text_outline,
      title: 'Cookies & Tracking',
      body:
          'We use cookies and similar technologies to remember your preferences, analyse site traffic, and serve relevant content. You can manage cookie preferences through your device settings.',
    ),
    _PolicySection(
      icon: Ionicons.person_outline,
      title: 'Your Rights',
      body:
          'You have the right to access, correct, or delete your personal data at any time. You may also opt out of marketing communications or request data portability by contacting our support team.',
    ),
    _PolicySection(
      icon: Ionicons.refresh_outline,
      title: 'Policy Updates',
      body:
          'We may update this policy periodically. When we do, we\'ll notify you via email or an in-app message. Continued use of Bharat Bhumi after updates constitutes acceptance of the revised policy.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return _SheetContainer(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _SheetHandle(),
          _SheetHeader(title: 'Privacy Policy'),
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Last updated chip
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: context.activeGreen.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Ionicons.time_outline,
                          size: 13,
                          color: context.activeGreen,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          'Last updated: March 2026',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: context.activeGreen,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'At Bharat Bhumi, we respect your privacy and are committed to protecting your personal information. This policy explains what we collect, how we use it, and your rights.',
                    style: TextStyle(
                      fontSize: 13,
                      color: context.subtitleColor,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ..._sections.asMap().entries.map(
                    (e) => _PolicyTile(section: e.value, index: e.key + 1),
                  ),
                  const SizedBox(height: 16),
                  _CardBox(
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: context.activeGreen.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Ionicons.mail_outline,
                            color: context.activeGreen,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Questions about this policy?',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: context.titleColor,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'privacy@bharatbhumi.in',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: context.activeGreen,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PolicyTile extends StatelessWidget {
  final _PolicySection section;
  final int index;
  const _PolicyTile({required this.section, required this.index});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: _CardBox(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: context.activeGreen.withOpacity(0.1),
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(section.icon, size: 18, color: context.activeGreen),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$index. ${section.title}',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: context.titleColor,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    section.body,
                    style: TextStyle(
                      fontSize: 13,
                      color: context.subtitleColor,
                      height: 1.55,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
