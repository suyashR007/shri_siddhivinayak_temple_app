enum FontType {
  mukta,
  tiroDevanagariMarathi;

  const FontType();

  String get fontFamily {
    switch (this) {
      case FontType.mukta:
        return 'Mukta';
      case FontType.tiroDevanagariMarathi:
        return 'TiroDevanagariMarathi';
    }
  }
}
