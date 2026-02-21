import 'dart:io';

String arabeRomain(int chifArabe) {
  var chifRomain = "";
  while (chifArabe > 0) {
    if (chifArabe >= 1000) {
      chifRomain += "M";
      chifArabe -= 1000;
    } else if (chifArabe >= 900) {
      chifRomain += "CM";
      chifArabe -= 900;
    } else if (chifArabe >= 500) {
      chifRomain += "D";
      chifArabe -= 500;
    } else if (chifArabe >= 400) {
      chifRomain += "CD";
      chifArabe -= 400;
    } else if (chifArabe >= 100) {
      chifRomain += "C";
      chifArabe -= 100;
    } else if (chifArabe >= 90) {
      chifRomain += "XC";
      chifArabe -= 90;
    } else if (chifArabe >= 50) {
      chifRomain += "L";
      chifArabe -= 50;
    } else if (chifArabe >= 40) {
      chifRomain += "XL";
      chifArabe -= 40;
    } else if (chifArabe >= 10) {
      chifRomain += "X";
      chifArabe -= 10;
    } else if (chifArabe >= 9) {
      chifRomain += "IX";
      chifArabe -= 9;
    } else if (chifArabe >= 5) {
      chifRomain += "V";
      chifArabe -= 5;
    } else if (chifArabe >= 4) {
      chifRomain += "IV";
      chifArabe -= 4;
    } else {
      chifRomain += "I";
      chifArabe -= 1;
    }
  }

  return chifRomain;
}

int romainArabe(String chifRomain) {
  Map<String, int> valeurs = {
    'I': 1,
    'V': 5,
    'X': 10,
    'L': 50,
    'C': 100,
    'D': 500,
    'M': 1000,
  };

  int chifArabe = 0;
  int i = 0;

  while (i < chifRomain.length) {
    int valActuelle = valeurs[chifRomain[i]]!;

    if (i + 1 < chifRomain.length) {
      int valSuivante = valeurs[chifRomain[i + 1]]!;

      if (valActuelle < valSuivante) {
        chifArabe += valSuivante - valActuelle;
        i += 2;
      } else {
        chifArabe += valActuelle;
        i += 1;
      }
    } else {
      chifArabe += valActuelle;
      i += 1;
    }
  }

  return chifArabe;
}

void main(List<String> arguments) {
  stdout.write("Entrer un chiffre arrabe : ");
  var Arabe = stdin.readLineSync() ?? "";
  var chifArabe = int.parse(Arabe);

  stdout.write("Entrer un chiffre romain : ");
  var romain = stdin.readLineSync() ?? "";

  if (chifArabe > 0 && chifArabe <= 3999) {
    stdout.writeln("La correspondace romaine : ${arabeRomain(chifArabe)}");
  } else {
    print('[Erreur] : valeur impossible a convertir');
  }
  stdout.write(
    "La correspondance arabe : ${romainArabe(romain.toUpperCase())}",
  );
}
