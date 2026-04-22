import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.blue.shade600,
        scaffoldBackgroundColor: Colors.grey.shade100,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 1,
          foregroundColor: Colors.blue.shade700,
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Colors.blue.shade600,
        ),
      ),
      home: const TelaInicial(),
    );
  }
}

// ===================== CLASSE ITEM =====================
class Item {
  String titulo;
  String subtitulo;
  String descricao;

  Item(this.titulo, this.subtitulo, this.descricao);
}

// ===================== TELA INICIAL =====================
class TelaInicial extends StatefulWidget {
  const TelaInicial({super.key});

  @override
  State<TelaInicial> createState() => _TelaInicialState();
}

class _TelaInicialState extends State<TelaInicial> {
  List<Item> experiencias = [];
  List<Item> projetos = [];
  List<Item> escolaridade = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Meu Perfil")),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage("images/img1.jpeg"),
            ),

            const SizedBox(height: 10),

            const Text(
              "Nicoly Quechini",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            botao(context, "Experiência", experiencias, Icons.work),
            botao(context, "Projetos", projetos, Icons.lightbulb),
            botao(context, "Escolaridade", escolaridade, Icons.school),
          ],
        ),
      ),
    );
  }

  Widget botao(BuildContext context, String titulo, List<Item> lista, IconData icone) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: Colors.white,
          foregroundColor: Colors.blue.shade700,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(color: Colors.blue.shade200),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icone),
            const SizedBox(width: 10),
            Text(titulo, style: const TextStyle(fontSize: 16)),
          ],
        ),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TelaLista(titulo, lista),
            ),
          );
          setState(() {});
        },
      ),
    );
  }
}

// ===================== TELA LISTA =====================
class TelaLista extends StatefulWidget {
  final String titulo;
  final List<Item> lista;

  const TelaLista(this.titulo, this.lista, {super.key});

  @override
  State<TelaLista> createState() => _TelaListaState();
}

class _TelaListaState extends State<TelaLista> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.titulo)),

      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: widget.lista.length,
        itemBuilder: (context, index) {
          final item = widget.lista[index];

          return Card(
            elevation: 2,
            shadowColor: Colors.black12,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              title: Text(
                formatarTitulo(widget.titulo, item),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),

              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  formatarSubtitulo(widget.titulo, item),
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
                ),
              ),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TelaDetalhe(item),
                  ),
                );
              },

              trailing: IconButton(
                icon: Icon(Icons.delete, color: Colors.red.shade300),
                onPressed: () {
                  setState(() {
                    widget.lista.removeAt(index);
                  });
                },
              ),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TelaFormulario(widget.titulo),
            ),
          ).then((valor) {
            if (valor != null) {
              setState(() {
                widget.lista.add(valor);
              });
            }
          });
        },
      ),
    );
  }

  // ---- FORMATADORES (Não mexa, já está perfeito)
  String formatarTitulo(String tipo, Item item) {
    if (tipo == "Experiência") return "Empresa: ${item.titulo}";
    if (tipo == "Projetos") return "Projeto: ${item.titulo}";
    return "Instituição: ${item.titulo}";
  }

  String formatarSubtitulo(String tipo, Item item) {
    if (tipo == "Experiência")
      return "Cargo: ${item.subtitulo}\nPeríodo: ${item.descricao}";

    if (tipo == "Projetos")
      return "Tecnologia: ${item.subtitulo}\nDetalhes: ${item.descricao}";

    return "Curso: ${item.subtitulo}\nAno: ${item.descricao}";
  }
}

// ===================== TELA DETALHE =====================
class TelaDetalhe extends StatelessWidget {
  final Item item;

  const TelaDetalhe(this.item, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item.titulo)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 3,
          shadowColor: Colors.black12,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.subtitulo,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),

                Text(item.descricao,
                    style: const TextStyle(fontSize: 16)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ===================== FORMULÁRIO =====================
class TelaFormulario extends StatelessWidget {
  final String tipo;

  final TextEditingController campo1 = TextEditingController();
  final TextEditingController campo2 = TextEditingController();
  final TextEditingController campo3 = TextEditingController();

  TelaFormulario(this.tipo, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Novo $tipo")),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            campo("Título → Empresa / Projeto / Instituição", campo1),
            campo("Subtítulo → Cargo / Tecnologia / Curso", campo2),
            campo("Detalhes → Período / Status / Ano", campo3),

            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade600,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text(
                "Salvar",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              onPressed: () {
                if (campo1.text.isNotEmpty &&
                    campo2.text.isNotEmpty &&
                    campo3.text.isNotEmpty) {
                  Navigator.pop(
                    context,
                    Item(
                      campo1.text,
                      campo2.text,
                      campo3.text,
                    ),
                  );
                }
              },
            )
          ],
        ),
      ),
    );
  }

  Widget campo(String label, TextEditingController c) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: c,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border:
              OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );
  }
}