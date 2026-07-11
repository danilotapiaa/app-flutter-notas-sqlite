
import 'package:laboratorio1u3/modelo/note_modelo.dart';
import 'package:laboratorio1u3/servicio/database_helper.dart';
import 'package:flutter/material.dart';



class NoteScreen extends StatelessWidget {
  final Note? note;
  const NoteScreen({
    Key? key,
    this.note
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();

    if(note != null){
      titleController.text = note!.title;
      descriptionController.text = note!.description;
    }

    return Scaffold(
      backgroundColor: const Color(0xFFE8F5E9),
      appBar: AppBar(
        title: Text(
          note == null ? 'Agregar Nota' : 'Modificar Nota',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF4CAF50),
        elevation: 4,
        shadowColor: const Color(0xFF2E7D32).withOpacity(0.5),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFE8F5E9),
              Color(0xFFC8E6C9),
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
          child: Column(
            children: [
              // Icono y título decorativo
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF81C784).withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  note == null ? Icons.note_add : Icons.edit_note,
                  size: 50,
                  color: const Color(0xFF388E3C),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                note == null ? '¿Qué nota desea registrar?' : 'Edite su nota',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B5E20),
                ),
              ),
              const SizedBox(height: 30),
              // Campo de título
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF388E3C).withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TextFormField(
                  controller: titleController,
                  maxLines: 1,
                  style: const TextStyle(color: Color(0xFF1B5E20)),
                  decoration: InputDecoration(
                    hintText: 'Tema',
                    labelText: 'Ingrese un Tema',
                    labelStyle: const TextStyle(color: Color(0xFF558B2F)),
                    hintStyle: TextStyle(color: const Color(0xFF558B2F).withOpacity(0.6)),
                    prefixIcon: const Icon(Icons.title, color: Color(0xFF66BB6A)),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderSide: const BorderSide(color: Color(0xFF81C784), width: 1.5),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Color(0xFFA5D6A7), width: 1.5),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Color(0xFF4CAF50), width: 2),
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Campo de contenido
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF388E3C).withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TextFormField(
                  controller: descriptionController,
                  style: const TextStyle(color: Color(0xFF1B5E20)),
                  decoration: InputDecoration(
                    hintText: 'Contenido',
                    labelText: 'Ingrese un Contenido',
                    labelStyle: const TextStyle(color: Color(0xFF558B2F)),
                    hintStyle: TextStyle(color: const Color(0xFF558B2F).withOpacity(0.6)),
                    prefixIcon: const Padding(
                      padding: EdgeInsets.only(bottom: 80),
                      child: Icon(Icons.description, color: Color(0xFF66BB6A)),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderSide: const BorderSide(color: Color(0xFF81C784), width: 1.5),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Color(0xFFA5D6A7), width: 1.5),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Color(0xFF4CAF50), width: 2),
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  keyboardType: TextInputType.multiline,
                  onChanged: (str) {},
                  maxLines: 5,
                ),
              ),
              const Spacer(),
              // Botón guardar/modificar
              Padding(
                padding: const EdgeInsets.only(bottom: 20.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF388E3C).withOpacity(0.4),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: SizedBox(
                    height: 55,
                    width: MediaQuery.of(context).size.width,
                    child: ElevatedButton(
                        onPressed: () async {
                          final title = titleController.value.text;
                          final description = descriptionController.value.text;

                          if (title.isEmpty || description.isEmpty) {
                            return;
                          }

                          final Note model = Note(title: title, description: description, id: note?.id);
                          if(note == null){
                            await DatabaseHelper.crearNota(model);
                          }else{
                            await DatabaseHelper.actualizarNota(model);
                          }

                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF4CAF50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              note == null ? Icons.save : Icons.update,
                              color: Colors.white,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              note == null ? 'Guardar' : 'Modificar',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        )),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
