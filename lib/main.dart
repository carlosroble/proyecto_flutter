import 'package:flutter/material.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ClavePorFecha(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ClavePorFecha extends StatefulWidget {
  @override
  _ClavePorFechaState createState() => _ClavePorFechaState();
}

class _ClavePorFechaState extends State<ClavePorFecha> {
  final diaCtrl = TextEditingController();
  final mesCtrl = TextEditingController();
  final anioCtrl = TextEditingController();

  String resultado = "";

  Map<String, String> claves = {
    "01-01-2026": "815927", "02-01-2026": "029448", "03-01-2026": "733549", "04-01-2026": "947654",
  "05-01-2026": "155775", "06-01-2026": "805735", "07-01-2026": "214688", "08-01-2026": "724749",
  "09-01-2026": "938854", "10-01-2026": "107075", "11-01-2026": "115947", "12-01-2026": "329458",
  "13-01-2026": "033569", "14-01-2026": "247674", "15-01-2026": "455785", "16-01-2026": "105755",
  "17-01-2026": "514698", "18-01-2026": "024769", "19-01-2026": "238874", "20-01-2026": "407085",
  "21-01-2026": "415957", "22-01-2026": "629468", "23-01-2026": "333579", "24-01-2026": "547684",
  "25-01-2026": "755795", "26-01-2026": "405765", "27-01-2026": "814708", "28-01-2026": "324779",
  "29-01-2026": "538884", "30-01-2026": "707095", "31-01-2026": "715967",

  // FEBRERO
  "01-02-2026": "917098", "02-02-2026": "221618", "03-02-2026": "885719", "04-02-2026": "049834",
  "05-02-2026": "257945", "06-02-2026": "907905", "07-02-2026": "316858", "08-02-2026": "826919",
  "09-02-2026": "130035", "10-02-2026": "209245", "11-02-2026": "217118", "12-02-2026": "521628",
  "13-02-2026": "135739", "14-02-2026": "349844", "15-02-2026": "557955", "16-02-2026": "207925",
  "17-02-2026": "616868", "18-02-2026": "126939", "19-02-2026": "430045", "20-02-2026": "509255",
  "21-02-2026": "517128", "22-02-2026": "821638", "23-02-2026": "435749", "24-02-2026": "649854",
  "25-02-2026": "857965", "26-02-2026": "507935", "27-02-2026": "916878", "28-02-2026": "426949",

  // MARZO
  "01-03-2026": "614148", "02-03-2026": "828658", "03-03-2026": "532769", "04-03-2026": "746874",
  "05-03-2026": "954985", "06-03-2026": "604955", "07-03-2026": "013908", "08-03-2026": "523969",
  "09-03-2026": "737075", "10-03-2026": "906285", "11-03-2026": "914158", "12-03-2026": "128678",
  "13-03-2026": "832779", "14-03-2026": "046894", "15-03-2026": "254006", "16-03-2026": "904965",
  "17-03-2026": "313918", "18-03-2026": "823979", "19-03-2026": "037095", "20-03-2026": "206305",
  "21-03-2026": "214178", "22-03-2026": "428688", "23-03-2026": "132799", "24-03-2026": "346904",
  "25-03-2026": "554016", "26-03-2026": "204985", "27-03-2026": "613928", "28-03-2026": "123999",
  "29-03-2026": "337105", "30-03-2026": "506315", "31-03-2026": "514188",

  // ABRIL
  "01-04-2026": "311278", "02-04-2026": "525788", "03-04-2026": "139899", "04-04-2026": "443005",
  "05-04-2026": "651116", "06-04-2026": "301086", "07-04-2026": "710029", "08-04-2026": "230090",
  "09-04-2026": "434205", "10-04-2026": "603415", "11-04-2026": "611288", "12-04-2026": "825798",
  "13-04-2026": "439909", "14-04-2026": "743015", "15-04-2026": "951126", "16-04-2026": "601096",
  "17-04-2026": "010049", "18-04-2026": "530100", "19-04-2026": "734215", "20-04-2026": "903425",
  "21-04-2026": "911298", "22-04-2026": "125818", "23-04-2026": "739919", "24-04-2026": "043035",
  "25-04-2026": "251146", "26-04-2026": "901106", "27-04-2026": "310059", "28-04-2026": "830110",
  "29-04-2026": "034235", "30-04-2026": "203445",

  // MAYO
  "01-05-2026": "", "02-05-2026": "", "03-05-2026": "", "04-05-2026": "",
  "05-05-2026": "", "06-05-2026": "", "07-05-2026": "", "08-05-2026": "",
  "09-05-2026": "", "10-05-2026": "", "11-05-2026": "", "12-05-2026": "",
  "13-05-2026": "", "14-05-2026": "", "15-05-2026": "", "16-05-2026": "",
  "17-05-2026": "", "18-05-2026": "", "19-05-2026": "", "20-05-2026": "",
  "21-05-2026": "", "22-05-2026": "", "23-05-2026": "", "24-05-2026": "",
  "25-05-2026": "", "26-05-2026": "", "27-05-2026": "", "28-05-2026": "",
  "29-05-2026": "", "30-05-2026": "", "31-05-2026": "",

  // JUNIO
  "01-06-2026": "", "02-06-2026": "", "03-06-2026": "", "04-06-2026": "",
  "05-06-2026": "", "06-06-2026": "", "07-06-2026": "", "08-06-2026": "",
  "09-06-2026": "", "10-06-2026": "", "11-06-2026": "", "12-06-2026": "",
  "13-06-2026": "", "14-06-2026": "", "15-06-2026": "", "16-06-2026": "",
  "17-06-2026": "", "18-06-2026": "", "19-06-2026": "", "20-06-2026": "",
  "21-06-2026": "", "22-06-2026": "", "23-06-2026": "", "24-06-2026": "",
  "25-06-2026": "", "26-06-2026": "", "27-06-2026": "", "28-06-2026": "",
  "29-06-2026": "", "30-06-2026": "",

  };

  void buscarClave() {
    String fecha =
        "${diaCtrl.text.padLeft(2, '0')}-${mesCtrl.text.padLeft(2, '0')}-${anioCtrl.text}";

    setState(() {
      resultado = claves[fecha] ?? "No hay clave para esta fecha";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false, // 🔒 evita que se mueva con teclado
      appBar: AppBar(title: Text("Clave diaria")),

      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF2F2F2F),
              Color(0xFF6E6E6E),
              Color(0xFFAFAFAF),
              Color(0xFF4A4A4A),
            ],
          ),
        ),

        child: Stack(
          children: [

            // 🏢 LOGO FIJO ARRIBA
            Positioned(
              top: -100,
              left: 0,
              right: 0,
              child: Center(
                child: Image.asset(
                  "assets/maper_1.png",
                  height: 400,
                ),
              ),
            ),

            // 📅 FECHA FIJA (no se mueve)
            Positioned(
              top: 140,
              left: 20,
              right: 20,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  Text(
                    "Data:",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  SizedBox(width: 10),

                  Expanded(
                    child: TextField(
                      controller: diaCtrl,
                      decoration: InputDecoration(
                        labelText: "Día",
                        labelStyle: TextStyle(color: Colors.white),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                        ),
                      ),
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white),
                    ),
                  ),

                  SizedBox(width: 8),

                  Expanded(
                    child: TextField(
                      controller: mesCtrl,
                      decoration: InputDecoration(
                        labelText: "Mes",
                        labelStyle: TextStyle(color: Colors.white),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                        ),
                      ),
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white),
                    ),
                  ),

                  SizedBox(width: 8),

                  Expanded(
                    child: TextField(
                      controller: anioCtrl,
                      decoration: InputDecoration(
                        labelText: "Año",
                        labelStyle: TextStyle(color: Colors.white),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                        ),
                      ),
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),

            // 🔘 BOTÓN FIJO
            Positioned(
              top: 220,
              left: 80,
              right: 80,
              child: ElevatedButton(
                onPressed: buscarClave,
                child: Text("Buscar clave"),
              ),
            ),

            // 📢 RESULTADO
            Positioned(
              top: 280,
              left: 20,
              right: 20,
              child: Center(
                child: Text(
                  resultado,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
