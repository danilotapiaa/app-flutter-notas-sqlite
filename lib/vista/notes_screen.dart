

import 'package:laboratorio1u3/vista/note_widget.dart';
import 'package:laboratorio1u3/modelo/note_modelo.dart';
import 'package:laboratorio1u3/servicio/database_helper.dart';
import 'package:flutter/material.dart';


import 'note_screen.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({Key? key}) : super(key: key);

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xFFE8F5E9),
        appBar: AppBar(
          title: const Text(
            'Registro de Notas de Texto',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          centerTitle: true,
          backgroundColor: const Color(0xFF4CAF50),
          elevation: 4,
          shadowColor: const Color(0xFF2E7D32).withOpacity(0.5),
        ),
        floatingActionButton: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF388E3C).withOpacity(0.4),
                blurRadius: 12,
                spreadRadius: 2,
              ),
            ],
          ),
          child: FloatingActionButton(
            onPressed: () async {
              await Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const NoteScreen()));
              setState(() {});
            },
            backgroundColor: const Color(0xFF66BB6A),
            child: const Icon(Icons.add, color: Colors.white, size: 28),
          ),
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
          child: FutureBuilder<List<Note>?>(
            future: DatabaseHelper.getAllNotes(),
            builder: (context, AsyncSnapshot<List<Note>?> snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: Color(0xFF4CAF50),
                  ),
                );
              } else if (snapshot.hasError) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline, size: 60, color: Color(0xFF388E3C)),
                      const SizedBox(height: 16),
                      Text(
                        snapshot.error.toString(),
                        style: const TextStyle(color: Color(0xFF1B5E20)),
                      ),
                    ],
                  ),
                );
              } else if (snapshot.hasData) {
                if (snapshot.data != null && snapshot.data!.isNotEmpty) {
                  return ListView.builder(
                    padding: const EdgeInsets.only(top: 10, bottom: 80),
                    itemBuilder: (context, index) => NoteWidget(
                      note: snapshot.data![index],
                      onTap: () async {
                        await Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => NoteScreen(
                                  note: snapshot.data![index],
                                )));
                        setState(() {});
                      },
                      onLongPress: () async {
                        showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                backgroundColor: const Color(0xFFE8F5E9),
                                title: const Row(
                                  children: [
                                    Icon(Icons.warning_amber_rounded, color: Color(0xFFE57373), size: 28),
                                    SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        '¿Está seguro de eliminar el registro?',
                                        style: TextStyle(
                                          color: Color(0xFF1B5E20),
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text(
                                      'Cancelar',
                                      style: TextStyle(color: Color(0xFF558B2F)),
                                    ),
                                  ),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFFE57373),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    onPressed: () async {
                                      await DatabaseHelper.eliminarNota(
                                          snapshot.data![index]);
                                      Navigator.pop(context);
                                      setState(() {});
                                    },
                                    child: const Text(
                                      'Eliminar',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                ],
                              );
                            });
                      },
                    ),
                    itemCount: snapshot.data!.length,
                  );
                }
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(30),
                        decoration: BoxDecoration(
                          color: const Color(0xFF81C784).withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.note_add_outlined,
                          size: 80,
                          color: Color(0xFF66BB6A),
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'No existen notas',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF2E7D32),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Toca el botón + para crear una nueva nota',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF558B2F),
                        ),
                      ),
                    ],
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        )
    );
  }
}
