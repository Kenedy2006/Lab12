import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const MyCupertinoApp());
}

/* =============================== THEME =============================== */

class AppTheme {
  static const primary = Color(0xFF0A84FF); // systemBlue
  static const primaryDark = Color(0xFF0060DF);
  static const accent = Color(0xFF64D2FF); // cyan suave
  static const bg = CupertinoColors.systemGroupedBackground;
  static const card = CupertinoColors.secondarySystemBackground;
  static const bar = CupertinoColors.systemGrey6;
  static const label = CupertinoColors.label;
  static const subLabel = CupertinoColors.secondaryLabel;
}

class MyCupertinoApp extends StatelessWidget {
  const MyCupertinoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      theme: CupertinoThemeData(
        brightness: Brightness.light,
        primaryColor: AppTheme.primary,
        scaffoldBackgroundColor: AppTheme.bg,
        barBackgroundColor: AppTheme.bar,
        textTheme: CupertinoTextThemeData(primaryColor: AppTheme.primary),
      ),
      home: LoginPage(),
    );
  }
}

/* ============================== HELPERS ============================== */

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({super.key, required this.text, this.onPressed});
  final String text;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    return Opacity(
      opacity: enabled ? 1 : 0.5,
      child: GestureDetector(
        onTap: enabled ? onPressed : null,
        child: Container(
          height: 44,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppTheme.primary, AppTheme.accent],
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x330A84FF),
                offset: Offset(0, 6),
                blurRadius: 12,
              )
            ],
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: const TextStyle(
              color: CupertinoColors.white,
              fontWeight: FontWeight.w600,
              letterSpacing: .3,
            ),
          ),
        ),
      ),
    );
  }
}

Widget sectionHeader(String text) => Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Text(
        text,
        style: const TextStyle(
          color: AppTheme.subLabel,
          fontSize: 13,
          letterSpacing: .2,
        ),
      ),
    );

class Separator extends StatelessWidget {
  const Separator({super.key, this.height = 1});
  final double height;

  @override
  Widget build(BuildContext context) {
    final color = CupertinoColors.separator.resolveFrom(context);
    return Container(height: height, color: color);
  }
}

/* =============================== LOGIN =============================== */

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;

  bool get _emailValid {
    final text = _emailCtrl.text.trim();
    final re = RegExp(r'^[\w\.\-]+@[\w\.\-]+\.[a-zA-Z]{2,}$');
    return re.hasMatch(text);
  }

  bool get _canSubmit => _emailValid && _passCtrl.text.trim().length >= 4;

  void _submit() {
    FocusScope.of(context).unfocus();
    Navigator.of(context).pushReplacement(
      CupertinoPageRoute(builder: (_) => const MenuPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final primary = CupertinoTheme.of(context).primaryColor;

    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('LOGIN'),
        border: null,
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 18),
          children: [
            sectionHeader('LOGIN'),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppTheme.card,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  CupertinoTextFormFieldRow(
                    controller: _emailCtrl,
                    placeholder: 'Email',
                    placeholderStyle:
                        const TextStyle(color: AppTheme.subLabel),
                    prefix: Icon(CupertinoIcons.envelope, color: primary),
                    keyboardType: TextInputType.emailAddress,
                    onChanged: (_) => setState(() {}),
                  ),
                  const Separator(),
                  CupertinoFormRow(
                    prefix: Icon(CupertinoIcons.lock, color: primary),
                    child: Row(
                      children: [
                        Expanded(
                          child: CupertinoTextField(
                            controller: _passCtrl,
                            placeholder: 'Password',
                            placeholderStyle: const TextStyle(
                                color: AppTheme.subLabel, fontSize: 16),
                            obscureText: _obscure,
                            onChanged: (_) => setState(() {}),
                            decoration: const BoxDecoration(
                              color: CupertinoColors.transparent,
                            ),
                          ),
                        ),
                        CupertinoButton(
                          padding: EdgeInsets.zero,
                          minSize: 28,
                          onPressed: () =>
                              setState(() => _obscure = !_obscure),
                          child: Icon(
                            _obscure
                                ? CupertinoIcons.eye
                                : CupertinoIcons.eye_slash,
                            size: 20,
                            color: primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: PrimaryButton(
                text: 'LOGIN',
                onPressed: _canSubmit ? _submit : null,
              ),
            ),
            if (!_emailValid && _emailCtrl.text.isNotEmpty)
              const Padding(
                padding: EdgeInsets.only(top: 10, left: 20, right: 20),
                child: Text(
                  'Ingresa un correo válido.',
                  style: TextStyle(color: CupertinoColors.systemRed),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/* ================================ MENÚ =============================== */

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  void _go(BuildContext context, Widget page) {
    Navigator.of(context).push(CupertinoPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final primary = CupertinoTheme.of(context).primaryColor;

    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('MENU'),
        border: null,
      ),
      child: SafeArea(
        child: ListView(
          children: [
            sectionHeader('MENU'),
            CupertinoListSection.insetGrouped(
              backgroundColor: AppTheme.card,
              children: [
                CupertinoListTile(
                  title: const Text('Home'),
                  leading: Icon(CupertinoIcons.house, color: primary),
                  trailing: const CupertinoListTileChevron(),
                  onTap: () => _go(context, const ItemsPage()),
                ),
                CupertinoListTile(
                  title: const Text('Profile'),
                  leading: Icon(CupertinoIcons.person, color: primary),
                  trailing: const CupertinoListTileChevron(),
                  onTap: () => _go(context, const ProfilePage()),
                ),
                CupertinoListTile(
                  title: const Text('Settings'),
                  leading: Icon(CupertinoIcons.settings, color: primary),
                  trailing: const CupertinoListTileChevron(),
                  onTap: () => _go(context, const SettingsPage()),
                ),
                CupertinoListTile(
                  title: const Text('Logout'),
                  leading:
                      Icon(CupertinoIcons.square_arrow_right, color: primary),
                  onTap: () {
                    Navigator.of(context).pushAndRemoveUntil(
                      CupertinoPageRoute(builder: (_) => const LoginPage()),
                      (route) => false,
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/* ================================ LISTA ============================== */

class ItemsPage extends StatelessWidget {
  const ItemsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final primary = CupertinoTheme.of(context).primaryColor;
    final items = List<String>.generate(8, (i) => 'Item ${i + 1}');

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: const Text('Items'),
        border: null,
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () => Navigator.of(context).push(
            CupertinoPageRoute(builder: (_) => const ProductFormPage()),
          ),
          child: Icon(CupertinoIcons.add, color: primary),
        ),
      ),
      child: SafeArea(
        child: ListView(
          children: [
            sectionHeader('Items'),
            CupertinoListSection.insetGrouped(
              backgroundColor: AppTheme.card,
              children: [
                for (final t in items)
                  CupertinoListTile(
                    title: Text(t),
                    leading: Icon(CupertinoIcons.square_list, color: primary),
                    trailing: const CupertinoListTileChevron(),
                    onTap: () {},
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/* ============================== FORM PRODUCTO ======================== */

class ProductFormPage extends StatefulWidget {
  const ProductFormPage({super.key});
  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _nameCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();

  bool get _validName => _nameCtrl.text.trim().isNotEmpty;
  bool get _validPrice {
    final v = double.tryParse(_priceCtrl.text.replaceAll(',', '.'));
    return v != null && v > 0;
  }

  bool get _canSave => _validName && _validPrice;

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    await showCupertinoDialog(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: const Text('Producto guardado'),
        content: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text('Nombre: ${_nameCtrl.text}\nPrecio: ${_priceCtrl.text}'),
        ),
        actions: [
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () => Navigator.pop(ctx),
            child: const Text('OK'),
          ),
        ],
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final primary = CupertinoTheme.of(context).primaryColor;

    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('REGISTRO DE PRODUCTOS'),
        border: null,
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            sectionHeader('REGISTRO DE PRODUCTOS'),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppTheme.card,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  CupertinoTextFormFieldRow(
                    controller: _nameCtrl,
                    placeholder: 'Nombre del producto',
                    placeholderStyle:
                        const TextStyle(color: AppTheme.subLabel),
                    prefix: Icon(CupertinoIcons.cube_box, color: primary),
                    onChanged: (_) => setState(() {}),
                  ),
                  const Separator(),
                  CupertinoTextFormFieldRow(
                    controller: _priceCtrl,
                    placeholder: 'Precio',
                    placeholderStyle:
                        const TextStyle(color: AppTheme.subLabel),
                    prefix: Icon(CupertinoIcons.money_dollar, color: primary),
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    onChanged: (_) => setState(() {}),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: PrimaryButton(
                text: 'GUARDAR',
                onPressed: _canSave ? _save : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* =============================== PROFILE ============================= */

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _nameCtrl = TextEditingController(text: 'Kenedy Ramos');
  final _emailCtrl = TextEditingController(text: 'Kenedy@example.com');
  final _phoneCtrl = TextEditingController(text: '+51 900 000 000');

  String get _initials {
    final parts = _nameCtrl.text.trim().split(RegExp(r'\s+'));
    final first = parts.isNotEmpty ? parts.first.characters.first : '';
    final last = parts.length > 1 ? parts.last.characters.first : '';
    return (first + last).toUpperCase();
  }

  bool get _validName => _nameCtrl.text.trim().isNotEmpty;
  bool get _validEmail {
    final re = RegExp(r'^[\w\.\-]+@[\w\.\-]+\.[a-zA-Z]{2,}$');
    return re.hasMatch(_emailCtrl.text.trim());
  }

  Future<void> _save() async {
    if (!_validName || !_validEmail) {
      await showCupertinoDialog(
        context: context,
        builder: (_) => const CupertinoAlertDialog(
          title: Text('Revisa tus datos'),
          content: Padding(
            padding: EdgeInsets.only(top: 8),
            child: Text('Nombre y correo deben ser válidos.'),
          ),
        ),
      );
      return;
    }
    FocusScope.of(context).unfocus();
    await showCupertinoDialog(
      context: context,
      builder: (_) => const CupertinoAlertDialog(
        title: Text('Perfil actualizado'),
        actions: [CupertinoDialogAction(child: Text('OK'))],
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final primary = CupertinoTheme.of(context).primaryColor;

    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('PERFIL'),
        border: null,
      ),
      child: SafeArea(
        child: ListView(
          children: [
            sectionHeader('TU PERFIL'),
            // Card con avatar
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: BoxDecoration(
                color: AppTheme.card,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  // Avatar circular (sin Material)
                  Container(
                    width: 84,
                    height: 84,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [AppTheme.primary, AppTheme.accent],
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Container(
                      width: 78,
                      height: 78,
                      decoration: const BoxDecoration(
                        color: CupertinoColors.white,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        _initials,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.primary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _nameCtrl.text,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.label,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _emailCtrl.text,
                    style: const TextStyle(
                      color: AppTheme.subLabel,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Campos editables
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppTheme.card,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  CupertinoTextFormFieldRow(
                    controller: _nameCtrl,
                    placeholder: 'Nombre completo',
                    prefix: Icon(CupertinoIcons.person, color: primary),
                    onChanged: (_) => setState(() {}),
                  ),
                  const Separator(),
                  CupertinoTextFormFieldRow(
                    controller: _emailCtrl,
                    placeholder: 'Correo',
                    keyboardType: TextInputType.emailAddress,
                    prefix: Icon(CupertinoIcons.at, color: primary),
                    onChanged: (_) => setState(() {}),
                  ),
                  const Separator(),
                  CupertinoTextFormFieldRow(
                    controller: _phoneCtrl,
                    placeholder: 'Teléfono',
                    keyboardType: TextInputType.phone,
                    prefix: Icon(CupertinoIcons.phone, color: primary),
                    onChanged: (_) => setState(() {}),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: PrimaryButton(text: 'GUARDAR CAMBIOS', onPressed: _save),
            ),
          ],
        ),
      ),
    );
  }
}

/* =============================== SETTINGS ============================ */

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsState {
  bool notifications = true;
  bool reminders = false;
  bool sounds = true;
  String theme = 'Sistema';
  String language = 'Español';
}

class _SettingsPageState extends State<SettingsPage> {
  final s = _SettingsState();

  void _pickTheme() async {
    final res = await showCupertinoModalPopup<String>(
      context: context,
      builder: (_) => CupertinoActionSheet(
        title: const Text('Tema'),
        actions: [
          CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(context, 'Claro'),
            child: const Text('Claro'),
          ),
          CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(context, 'Oscuro'),
            child: const Text('Oscuro'),
          ),
          CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(context, 'Sistema'),
            child: const Text('Sistema'),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(context),
          isDefaultAction: true,
          child: const Text('Cancelar'),
        ),
      ),
    );
    if (res != null) setState(() => s.theme = res);
  }

  void _pickLanguage() async {
    final res = await showCupertinoModalPopup<String>(
      context: context,
      builder: (_) => CupertinoActionSheet(
        title: const Text('Idioma'),
        actions: [
          CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(context, 'Español'),
            child: const Text('Español'),
          ),
          CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(context, 'English'),
            child: const Text('English'),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(context),
          isDefaultAction: true,
          child: const Text('Cancelar'),
        ),
      ),
    );
    if (res != null) setState(() => s.language = res);
  }

  void _changePassword() async {
    await showCupertinoDialog(
      context: context,
      builder: (_) => const CupertinoAlertDialog(
        title: Text('Cambiar contraseña'),
        content: Padding(
          padding: EdgeInsets.only(top: 8),
          child: Text('Función demo (no implementada).'),
        ),
        actions: [CupertinoDialogAction(child: Text('OK'))],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final primary = CupertinoTheme.of(context).primaryColor;

    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('SETTINGS'),
        border: null,
      ),
      child: SafeArea(
        child: ListView(
          children: [
            sectionHeader('CUENTA'),
            CupertinoListSection.insetGrouped(
              backgroundColor: AppTheme.card,
              children: [
                CupertinoListTile(
                  leading: Icon(CupertinoIcons.person_crop_circle, color: primary),
                  title: const Text('Perfil'),
                  additionalInfo: const Text('Editar'),
                  trailing: const CupertinoListTileChevron(),
                  onTap: () => Navigator.of(context).push(
                    CupertinoPageRoute(builder: (_) => const ProfilePage()),
                  ),
                ),
                CupertinoListTile(
                  leading: Icon(CupertinoIcons.lock_rotation, color: primary),
                  title: const Text('Cambiar contraseña'),
                  onTap: _changePassword,
                ),
              ],
            ),
            sectionHeader('PREFERENCIAS'),
            CupertinoListSection.insetGrouped(
              backgroundColor: AppTheme.card,
              children: [
                CupertinoListTile(
                  leading: Icon(CupertinoIcons.bell, color: primary),
                  title: const Text('Notificaciones'),
                  trailing: CupertinoSwitch(
                    value: s.notifications,
                    onChanged: (v) => setState(() => s.notifications = v),
                  ),
                ),
                CupertinoListTile(
                  leading: Icon(CupertinoIcons.alarm, color: primary),
                  title: const Text('Recordatorios'),
                  trailing: CupertinoSwitch(
                    value: s.reminders,
                    onChanged: (v) => setState(() => s.reminders = v),
                  ),
                ),
                CupertinoListTile(
                  leading: Icon(CupertinoIcons.speaker_2, color: primary),
                  title: const Text('Sonidos'),
                  trailing: CupertinoSwitch(
                    value: s.sounds,
                    onChanged: (v) => setState(() => s.sounds = v),
                  ),
                ),
                CupertinoListTile(
                  leading: Icon(CupertinoIcons.paintbrush, color: primary),
                  title: const Text('Tema'),
                  additionalInfo: Text(s.theme),
                  trailing: const CupertinoListTileChevron(),
                  onTap: _pickTheme,
                ),
                CupertinoListTile(
                  leading: Icon(CupertinoIcons.globe, color: primary),
                  title: const Text('Idioma'),
                  additionalInfo: Text(s.language),
                  trailing: const CupertinoListTileChevron(),
                  onTap: _pickLanguage,
                ),
              ],
            ),
            sectionHeader('ACERCA DE'),
            CupertinoListSection.insetGrouped(
              backgroundColor: AppTheme.card,
              children: const [
                CupertinoListTile(
                  title: Text('Versión'),
                  additionalInfo: Text('1.0.0'),
                ),
                CupertinoListTile(
                  title: Text('Términos y privacidad'),
                  trailing: CupertinoListTileChevron(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/* ============================== PLACEHOLDER ========================== */

class PlaceholderPage extends StatelessWidget {
  const PlaceholderPage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    final primary = CupertinoTheme.of(context).primaryColor;
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(middle: Text(title), border: null),
      child: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(CupertinoIcons.wrench, color: primary, size: 36),
              const SizedBox(height: 10),
              const Text(
                'Pantalla en construcción',
                style: TextStyle(color: AppTheme.subLabel),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
