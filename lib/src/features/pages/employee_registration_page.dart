import 'package:flutter/material.dart';

class EmployeeRegistrationPage extends StatefulWidget {
  const EmployeeRegistrationPage({super.key});

  @override
  State<EmployeeRegistrationPage> createState() =>
      _EmployeeRegistrationPageState();
}

class _EmployeeRegistrationPageState extends State<EmployeeRegistrationPage> {
  static const Color _primary = Color(0xFF1557C8);
  static const Color _darkBlue = Color(0xFF092F73);
  static const Color _success = Color(0xFF0FA968);
  static const Color _background = Color(0xFFF4F7FC);
  static const Color _border = Color(0xFFD8E1EF);
  static const Color _textPrimary = Color(0xFF183153);
  static const Color _textSecondary = Color(0xFF6B7B95);

  int _selectedTab = 0;

  bool _dpiFrontCaptured = false;
  bool _dpiBackCaptured = false;
  bool _employeePhotoCaptured = false;

  String? _selectedSex;

  final TextEditingController _companyController = TextEditingController(
    text: 'Finca Popoyán',
  );

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _cuiController = TextEditingController();
  final TextEditingController _positionController = TextEditingController();
  final TextEditingController _bloodCodeController = TextEditingController();
  final TextEditingController _urineCodeController = TextEditingController();
  final TextEditingController _stoolCodeController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _requestNumberController =
      TextEditingController();

  @override
  void dispose() {
    _companyController.dispose();
    _nameController.dispose();
    _cuiController.dispose();
    _positionController.dispose();
    _bloodCodeController.dispose();
    _urineCodeController.dispose();
    _stoolCodeController.dispose();
    _ageController.dispose();
    _requestNumberController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }

  void _resetForm() {
    setState(() {
      _dpiFrontCaptured = false;
      _dpiBackCaptured = false;
      _employeePhotoCaptured = false;
      _selectedSex = null;

      _nameController.clear();
      _cuiController.clear();
      _positionController.clear();
      _bloodCodeController.clear();
      _urineCodeController.clear();
      _stoolCodeController.clear();
      _ageController.clear();
      _requestNumberController.clear();
    });
  }

  void _savePerson() {
    FocusScope.of(context).unfocus();

    if (_nameController.text.trim().isEmpty) {
      _showMessage('Ingresa el nombre completo.');
      return;
    }

    if (_cuiController.text.trim().length != 13) {
      _showMessage('El CUI debe contener 13 dígitos.');
      return;
    }

    if (!_dpiFrontCaptured || !_dpiBackCaptured) {
      _showMessage('Captura el frente y reverso del DPI.');
      return;
    }

    if (!_employeePhotoCaptured) {
      _showMessage('Captura la foto del colaborador.');
      return;
    }

    _showMessage('Persona guardada correctamente.');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildTabs(),
            Expanded(
              child: IndexedStack(
                index: _selectedTab,
                children: [_buildRegistrationForm(), const _EmptyListView()],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 16, 16, 16),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF07316F), Color(0xFF0B4FA4)],
        ),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Jornada T-Salud',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Soluciones IT • captura en campo • v19',
                  style: TextStyle(
                    color: Color(0xFFD9E8FF),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 38,
            height: 38,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFF11B7C8),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              '0',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    return Container(
      color: Colors.white,
      child: Row(
        children: [
          _TabButton(
            label: 'Nuevo registro',
            selected: _selectedTab == 0,
            onTap: () {
              setState(() => _selectedTab = 0);
            },
          ),
          _TabButton(
            label: 'Lista',
            selected: _selectedTab == 1,
            onTap: () {
              setState(() => _selectedTab = 1);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildRegistrationForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(14, 16, 14, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _FieldTitle(text: 'Finca / Empresa', requiredField: true),
          const SizedBox(height: 7),
          TextFormField(
            controller: _companyController,
            decoration: _inputDecoration(
              hintText: 'Ej. Finca Popoyán',
              prefixIcon: Icons.business_rounded,
            ),
          ),
          const SizedBox(height: 20),

          _StepSection(
            number: 1,
            title: 'Escanear el DPI',
            child: Column(
              children: [
                _DocumentCaptureCard(
                  title: 'DPI — FRENTE',
                  captured: _dpiFrontCaptured,
                  icon: Icons.badge_outlined,
                  onScan: () {
                    setState(() => _dpiFrontCaptured = true);
                  },
                  onGallery: () {
                    setState(() => _dpiFrontCaptured = true);
                  },
                ),
                const SizedBox(height: 12),
                _DocumentCaptureCard(
                  title: 'DPI — REVERSO',
                  captured: _dpiBackCaptured,
                  icon: Icons.credit_card_rounded,
                  onScan: () {
                    setState(() => _dpiBackCaptured = true);
                  },
                  onGallery: () {
                    setState(() => _dpiBackCaptured = true);
                  },
                ),
                const SizedBox(height: 14),
                const _InformationBox(
                  icon: Icons.info_outline_rounded,
                  text:
                      'Apoya el DPI acostado sobre una mesa, con buena iluminación y asegúrate de que aparezca completo.',
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          _StepSection(
            number: 2,
            title: 'Verificar datos',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _FieldTitle(text: 'Nombre completo', requiredField: true),
                const SizedBox(height: 7),
                TextFormField(
                  controller: _nameController,
                  textCapitalization: TextCapitalization.words,
                  decoration: _inputDecoration(
                    hintText: 'Nombres y apellidos',
                    prefixIcon: Icons.person_outline_rounded,
                  ),
                ),
                const SizedBox(height: 14),

                LayoutBuilder(
                  builder: (context, constraints) {
                    if (constraints.maxWidth < 430) {
                      return Column(
                        children: [
                          _buildCuiField(),
                          const SizedBox(height: 14),
                          _buildPositionField(),
                        ],
                      );
                    }

                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: _buildCuiField()),
                        const SizedBox(width: 12),
                        Expanded(child: _buildPositionField()),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 14),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _SmallField(
                        label: 'Cód. sangre',
                        controller: _bloodCodeController,
                        hintText: 'Etiqueta',
                        icon: Icons.water_drop_outlined,
                      ),
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: _SmallField(
                        label: 'Cód. orina',
                        controller: _urineCodeController,
                        hintText: 'Etiqueta',
                        icon: Icons.science_outlined,
                      ),
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: _SmallField(
                        label: 'Cód. heces',
                        controller: _stoolCodeController,
                        hintText: 'Etiqueta',
                        icon: Icons.biotech_outlined,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _buildSexField()),
                    const SizedBox(width: 9),
                    Expanded(
                      child: _SmallField(
                        label: 'Edad',
                        controller: _ageController,
                        hintText: 'años',
                        keyboardType: TextInputType.number,
                      ),
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: _SmallField(
                        label: 'No. solicitud',
                        controller: _requestNumberController,
                        hintText: 'Ej. /07',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          _StepSection(
            number: 3,
            title: 'Foto del colaborador',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildEmployeePhotoCard(),
                const SizedBox(height: 14),
                const _PhotoRequirementsCard(),
                const SizedBox(height: 14),
                const _GoodPhotoExamples(),
                const SizedBox(height: 14),
                const _TipBox(),
              ],
            ),
          ),

          const SizedBox(height: 18),
          _buildBottomActions(),
        ],
      ),
    );
  }

  Widget _buildCuiField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _FieldTitle(text: 'CUI (DPI)', requiredField: true),
        const SizedBox(height: 7),
        TextFormField(
          controller: _cuiController,
          keyboardType: TextInputType.number,
          maxLength: 13,
          decoration: _inputDecoration(
            hintText: '13 dígitos',
            prefixIcon: Icons.numbers_rounded,
          ).copyWith(counterText: ''),
        ),
      ],
    );
  }

  Widget _buildPositionField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _FieldTitle(text: 'Puesto'),
        const SizedBox(height: 7),
        TextFormField(
          controller: _positionController,
          textCapitalization: TextCapitalization.words,
          decoration: _inputDecoration(
            hintText: 'Ej. Cortador',
            prefixIcon: Icons.work_outline_rounded,
          ),
        ),
      ],
    );
  }

  Widget _buildSexField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _FieldTitle(text: 'Sexo'),
        const SizedBox(height: 7),
        DropdownButtonFormField<String>(
          value: _selectedSex,
          isExpanded: true,
          decoration: _inputDecoration(hintText: 'Seleccionar').copyWith(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 15,
            ),
          ),
          items: const [
            DropdownMenuItem(value: 'M', child: Text('Masculino')),
            DropdownMenuItem(value: 'F', child: Text('Femenino')),
          ],
          onChanged: (value) {
            setState(() => _selectedSex = value);
          },
        ),
      ],
    );
  }

  Widget _buildEmployeePhotoCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _border),
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            constraints: const BoxConstraints(minHeight: 190),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFE),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xFFC8D6EB),
                style: BorderStyle.solid,
              ),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F0FC),
                    borderRadius: BorderRadius.circular(60),
                  ),
                  child: Icon(
                    _employeePhotoCaptured
                        ? Icons.check_circle_rounded
                        : Icons.person_rounded,
                    size: 62,
                    color: _employeePhotoCaptured
                        ? _success
                        : const Color(0xFF7CA4D7),
                  ),
                ),
                Positioned(
                  right: 20,
                  bottom: 18,
                  child: Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(color: _border),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x16000000),
                          blurRadius: 12,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.photo_camera_outlined,
                      color: _primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Foto del colaborador *',
                      style: TextStyle(
                        color: _textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      _employeePhotoCaptured
                          ? 'Foto capturada'
                          : 'Sin capturar',
                      style: TextStyle(
                        color: _employeePhotoCaptured
                            ? _success
                            : _textSecondary,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              if (_employeePhotoCaptured)
                IconButton(
                  tooltip: 'Eliminar foto',
                  onPressed: () {
                    setState(() => _employeePhotoCaptured = false);
                  },
                  icon: const Icon(
                    Icons.delete_outline_rounded,
                    color: Colors.redAccent,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: FilledButton.icon(
              onPressed: () {
                setState(() => _employeePhotoCaptured = true);
              },
              style: FilledButton.styleFrom(
                backgroundColor: _primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
              icon: const Icon(Icons.photo_camera_outlined),
              label: Text(
                _employeePhotoCaptured ? 'Volver a tomar' : 'Tomar foto',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomActions() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmall = constraints.maxWidth < 360;

        final clearButton = OutlinedButton.icon(
          onPressed: _resetForm,
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(52),
            foregroundColor: Colors.redAccent,
            side: const BorderSide(color: _border),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(13),
            ),
          ),
          icon: const Icon(Icons.delete_outline_rounded),
          label: const Text(
            'Limpiar todo',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
        );

        final saveButton = FilledButton.icon(
          onPressed: _savePerson,
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(52),
            backgroundColor: _success,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(13),
            ),
          ),
          icon: const Icon(Icons.lock_outline_rounded),
          label: const Text(
            'Guardar persona',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
        );

        if (isSmall) {
          return Column(
            children: [saveButton, const SizedBox(height: 10), clearButton],
          );
        }

        return Row(
          children: [
            Expanded(child: clearButton),
            const SizedBox(width: 12),
            Expanded(child: saveButton),
          ],
        );
      },
    );
  }

  InputDecoration _inputDecoration({
    required String hintText,
    IconData? prefixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(color: Color(0xFF8896AD), fontSize: 14),
      prefixIcon: prefixIcon == null
          ? null
          : Icon(prefixIcon, size: 21, color: const Color(0xFF7186A5)),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: const BorderSide(color: _border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: const BorderSide(color: _border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: const BorderSide(color: _primary, width: 1.6),
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _TabButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 15),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: selected ? const Color(0xFF1557C8) : Colors.transparent,
                width: 3,
              ),
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selected
                  ? const Color(0xFF1557C8)
                  : const Color(0xFF7B88A0),
              fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class _StepSection extends StatelessWidget {
  final int number;
  final String title;
  final Widget child;

  const _StepSection({
    required this.number,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFD9E3F1)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0B0C2C5E),
            blurRadius: 14,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            decoration: const BoxDecoration(
              color: Color(0xFFE8F0FC),
              borderRadius: BorderRadius.vertical(top: Radius.circular(17)),
            ),
            child: Row(
              children: [
                Container(
                  width: 31,
                  height: 31,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1557C8),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(
                    '$number',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'PASO $number · $title',
                    style: const TextStyle(
                      color: Color(0xFF12366C),
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(padding: const EdgeInsets.all(14), child: child),
        ],
      ),
    );
  }
}

class _DocumentCaptureCard extends StatelessWidget {
  final String title;
  final bool captured;
  final IconData icon;
  final VoidCallback onScan;
  final VoidCallback onGallery;

  const _DocumentCaptureCard({
    required this.title,
    required this.captured,
    required this.icon,
    required this.onScan,
    required this.onGallery,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: captured ? const Color(0xFFF2FBF7) : const Color(0xFFF9FBFE),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: captured ? const Color(0xFF8DDAB8) : const Color(0xFFD9E3F1),
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 380;

          final details = Row(
            children: [
              Container(
                width: 58,
                height: 70,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF1FC),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, size: 32, color: const Color(0xFF2A78D1)),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$title *',
                      style: const TextStyle(
                        color: Color(0xFF183153),
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        if (captured) ...[
                          const Icon(
                            Icons.check_circle_rounded,
                            color: Color(0xFF0FA968),
                            size: 17,
                          ),
                          const SizedBox(width: 5),
                        ],
                        Text(
                          captured ? 'Capturado' : 'Sin capturar',
                          style: TextStyle(
                            color: captured
                                ? const Color(0xFF0B8C58)
                                : const Color(0xFF74829A),
                            fontSize: 12,
                            fontWeight: captured
                                ? FontWeight.w700
                                : FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );

          final buttons = Column(
            children: [
              SizedBox(
                width: double.infinity,
                height: 42,
                child: FilledButton.icon(
                  onPressed: onScan,
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF1557C8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(11),
                    ),
                  ),
                  icon: const Icon(Icons.photo_camera_outlined, size: 19),
                  label: Text(
                    captured ? 'Repetir' : 'Escanear',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                height: 42,
                child: OutlinedButton.icon(
                  onPressed: onGallery,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF4F6485),
                    side: const BorderSide(color: Color(0xFFCDD8E8)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(11),
                    ),
                  ),
                  icon: const Icon(Icons.upload_file_outlined, size: 18),
                  label: const Text(
                    'Galería / PDF',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          );

          if (compact) {
            return Column(
              children: [details, const SizedBox(height: 13), buttons],
            );
          }

          return Row(
            children: [
              Expanded(child: details),
              const SizedBox(width: 12),
              SizedBox(width: 145, child: buttons),
            ],
          );
        },
      ),
    );
  }
}

class _InformationBox extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InformationBox({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F7FF),
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: const Color(0xFFC8D9F3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF1557C8), size: 22),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              'Apoya el DPI acostado sobre una mesa, con buena iluminación y asegúrate de que aparezca completo.',
              style: TextStyle(
                color: Color(0xFF34557D),
                fontSize: 12.5,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FieldTitle extends StatelessWidget {
  final String text;
  final bool requiredField;

  const _FieldTitle({required this.text, this.requiredField = false});

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        text: text,
        children: [
          if (requiredField)
            const TextSpan(
              text: ' *',
              style: TextStyle(color: Colors.redAccent),
            ),
        ],
      ),
      style: const TextStyle(
        color: Color(0xFF274364),
        fontSize: 12.5,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _SmallField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String hintText;
  final IconData? icon;
  final TextInputType? keyboardType;

  const _SmallField({
    required this.label,
    required this.controller,
    required this.hintText,
    this.icon,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _FieldTitle(text: label),
        const SizedBox(height: 7),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: const TextStyle(
              color: Color(0xFF8896AD),
              fontSize: 12.5,
            ),
            prefixIcon: icon == null
                ? null
                : Icon(icon, size: 18, color: const Color(0xFF7186A5)),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 11,
              vertical: 15,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFD8E1EF)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFD8E1EF)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Color(0xFF1557C8),
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PhotoRequirementsCard extends StatelessWidget {
  const _PhotoRequirementsCard();

  @override
  Widget build(BuildContext context) {
    const requirements = [
      'Pared clara de fondo y persona a un paso de la pared.',
      'Luz de frente, nunca a contraluz.',
      'Cabeza y hombros visibles.',
      'Sin gorra ni lentes oscuros.',
    ];

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFF1FBF8),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFBFE8DA)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.check_circle_outline_rounded,
                color: Color(0xFF0FA968),
                size: 22,
              ),
              SizedBox(width: 8),
              Text(
                'Requisitos para la foto',
                style: TextStyle(
                  color: Color(0xFF17644E),
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 11),
          ...requirements.map(
            (requirement) => Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.check_rounded,
                    size: 18,
                    color: Color(0xFF0FA968),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      requirement,
                      style: const TextStyle(
                        color: Color(0xFF3D5A67),
                        fontSize: 12.5,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GoodPhotoExamples extends StatelessWidget {
  const _GoodPhotoExamples();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD8E1EF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Ejemplos para tomar la foto',
            style: TextStyle(
              color: Color(0xFF274364),
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: const [
              Expanded(
                child: _PhotoExample(
                  label: 'Correcto',
                  icon: Icons.person_rounded,
                  valid: true,
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: _PhotoExample(
                  label: 'Contraluz',
                  icon: Icons.wb_sunny_outlined,
                  valid: false,
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: _PhotoExample(
                  label: 'Con gorra',
                  icon: Icons.sports_baseball_outlined,
                  valid: false,
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: _PhotoExample(
                  label: 'Con lentes',
                  icon: Icons.visibility_off_outlined,
                  valid: false,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PhotoExample extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool valid;

  const _PhotoExample({
    required this.label,
    required this.icon,
    required this.valid,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              height: 74,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFF0F4FA),
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(icon, size: 40, color: const Color(0xFF6D87AA)),
            ),
            Positioned(
              right: -3,
              bottom: -5,
              child: Container(
                width: 23,
                height: 23,
                decoration: BoxDecoration(
                  color: valid ? const Color(0xFF0FA968) : Colors.redAccent,
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Icon(
                  valid ? Icons.check_rounded : Icons.close_rounded,
                  color: Colors.white,
                  size: 15,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Color(0xFF60708A), fontSize: 10.5),
        ),
      ],
    );
  }
}

class _TipBox extends StatelessWidget {
  const _TipBox();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F5FF),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFDDD2FF)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.lightbulb_outline_rounded, color: Color(0xFF7444D4)),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Consejo: verifica que el rostro se vea enfocado antes de continuar.',
              style: TextStyle(
                color: Color(0xFF604A90),
                fontSize: 12.5,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyListView extends StatelessWidget {
  const _EmptyListView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.people_outline_rounded,
              size: 72,
              color: Color(0xFF9AADCA),
            ),
            SizedBox(height: 14),
            Text(
              'Todavía no hay personas registradas',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF274364),
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: 6),
            Text(
              'Los registros guardados aparecerán aquí.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFF7B88A0)),
            ),
          ],
        ),
      ),
    );
  }
}
