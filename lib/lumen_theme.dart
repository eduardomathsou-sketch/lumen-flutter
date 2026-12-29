import 'package:flutter/material.dart';

/// Paleta e tipografia da loja: fundo areia (sem branco puro, que cansa a vista),
/// cartões marfim, preto quente com dourado no topo, na barra e nos botões,
/// Montserrat no texto e Bodoni Moda nos títulos e preços.
class Lumen {
  static const background = Color(0xFFE9E2D6);
  static const surface = Color(0xFFF6F1E8);
  static const ink = Color(0xFF111111);
  // Preto quente das barras (topo, barra de baixo, rodapé e selos).
  static const night = Color(0xFF15120E);
  static const text = Color(0xFF3B352E);
  // Contraste ≥ 4,5:1 sobre o fundo areia (texto pequeno legível).
  static const muted = Color(0xFF625A4F);
  static const faint = Color(0xFF978C7D);
  static const border = Color(0x47A6884F);
  static const gold = Color(0xFFCBA96B);
  static const goldLight = Color(0xFFE6CC95);
  static const goldDeep = Color(0xFF7A5C2E);
  static const sale = Color(0xFFD93A3A);
  static const footer = night;

  static const sans = 'Montserrat';
  static const display = 'Bodoni';

  static BorderRadius get radius => BorderRadius.circular(8);
  static BoxDecoration card({Color color = surface}) => BoxDecoration(
    color: color,
    borderRadius: radius,
    border: Border.all(color: border, width: .8),
  );

  /// Rótulo de seção: pequeno, em caixa alta.
  static const label = TextStyle(
    fontFamily: sans,
    color: goldDeep,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    letterSpacing: 1.4,
  );

  static TextStyle displayStyle(double size, {Color color = ink, FontWeight weight = FontWeight.w400}) =>
      TextStyle(
        fontFamily: display,
        color: color,
        fontSize: size,
        fontWeight: weight,
        height: 1.1,
      );
}

ThemeData lumenTheme() {
  // Paleta neutra (preto, branco e cinzas): sem isso o Flutter inventa tons
  // azulados para os "containers" (ex.: o círculo do perfil saía ciano).
  final scheme = ColorScheme.fromSeed(
    seedColor: Lumen.ink,
    dynamicSchemeVariant: DynamicSchemeVariant.monochrome,
    brightness: Brightness.light,
    primary: Lumen.ink,
    primaryContainer: const Color(0xFFF3EEE7),
    onPrimaryContainer: Lumen.ink,
    secondaryContainer: const Color(0xFFF3EADB),
    onSecondaryContainer: Lumen.ink,
    onPrimary: Lumen.goldLight,
    secondary: Lumen.gold,
    surface: Lumen.surface,
    onSurface: Lumen.ink,
    error: Lumen.sale,
    outline: const Color(0x33111111),
    outlineVariant: Lumen.border,
  );
  final shape = RoundedRectangleBorder(borderRadius: Lumen.radius);
  const buttonText = TextStyle(
    fontFamily: Lumen.sans,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    letterSpacing: .4,
  );
  final base = ThemeData(useMaterial3: true, colorScheme: scheme, fontFamily: Lumen.sans);
  return base.copyWith(
    scaffoldBackgroundColor: Lumen.background,
    textTheme: base.textTheme.copyWith(
      displaySmall: Lumen.displayStyle(36),
      headlineLarge: Lumen.displayStyle(34),
      headlineMedium: Lumen.displayStyle(30),
      headlineSmall: Lumen.displayStyle(26),
      titleLarge: const TextStyle(
        fontFamily: Lumen.sans,
        fontSize: 20,
        fontWeight: FontWeight.w800,
        color: Lumen.ink,
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Lumen.night,
      foregroundColor: Lumen.goldLight,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: .5,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontFamily: Lumen.sans,
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: Lumen.goldLight,
      ),
    ),
    cardTheme: CardThemeData(
      color: Lumen.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: Lumen.radius,
        side: const BorderSide(color: Lumen.border, width: .8),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: Lumen.ink,
        foregroundColor: Lumen.goldLight,
        disabledBackgroundColor: const Color(0xFFDCD3C4),
        disabledForegroundColor: Lumen.faint,
        minimumSize: const Size(48, 48),
        shape: shape,
        textStyle: buttonText,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: Lumen.ink,
        side: const BorderSide(color: Lumen.ink, width: .8),
        minimumSize: const Size(48, 48),
        shape: shape,
        textStyle: buttonText,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: Lumen.ink, textStyle: buttonText),
    ),
    chipTheme: base.chipTheme.copyWith(
      backgroundColor: Lumen.surface,
      selectedColor: Lumen.ink,
      side: const BorderSide(color: Lumen.border),
      shape: shape,
      // Selecionado = fundo preto e texto dourado; os demais, marfim com texto preto.
      labelStyle: TextStyle(
        fontFamily: Lumen.sans,
        fontWeight: FontWeight.w600,
        color: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected) ? Lumen.goldLight : Lumen.ink,
        ),
      ),
      checkmarkColor: Lumen.goldLight,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Lumen.surface,
      border: OutlineInputBorder(borderRadius: Lumen.radius, borderSide: const BorderSide(color: Color(0xFFD8CCB8))),
      enabledBorder: OutlineInputBorder(borderRadius: Lumen.radius, borderSide: const BorderSide(color: Color(0xFFD8CCB8))),
      focusedBorder: OutlineInputBorder(borderRadius: Lumen.radius, borderSide: const BorderSide(color: Lumen.ink, width: 1.2)),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: Lumen.ink,
      contentTextStyle: const TextStyle(fontFamily: Lumen.sans, color: Colors.white),
    ),
    dividerTheme: const DividerThemeData(color: Lumen.border),
  );
}
