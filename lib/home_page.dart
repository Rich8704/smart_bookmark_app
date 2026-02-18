import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'login_page.dart';

class HomePage extends StatelessWidget {
  HomePage({Key? key}) : super(key: key);

  final TextEditingController titleController = TextEditingController();
  final TextEditingController urlController = TextEditingController();

  final String uid = FirebaseAuth.instance.currentUser!.uid;

  void addBookmark() {
    if (titleController.text.isEmpty ||
        urlController.text.isEmpty) return;

    FirebaseFirestore.instance
        .collection("users")
        .doc(uid)
        .collection("bookmarks")
        .add({
      "title": titleController.text.trim(),
      "url": urlController.text.trim(),
      "time": DateTime.now(),
    });

    titleController.clear();
    urlController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Smart Bookmark",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              await GoogleSignIn().signOut();

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => LoginPage(),
                ),
              );
            },
          )
        ],
      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,

        // Gradient Background
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF2196F3), // Blue
              Color(0xFF9C27B0), // Purple
            ],
          ),
        ),

        child: Column(
          children: [

            // INPUT CARD
            Card(
              margin: const EdgeInsets.all(12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),

              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [

                    TextField(
                      controller: titleController,
                      decoration: InputDecoration(
                        hintText: "Bookmark Title",
                        prefixIcon: const Icon(Icons.title),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    TextField(
                      controller: urlController,
                      decoration: InputDecoration(
                        hintText: "Website URL",
                        prefixIcon: const Icon(Icons.link),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: addBookmark,
                        child: const Text("Save Bookmark"),
                      ),
                    ),

                  ],
                ),
              ),
            ),

            // BOOKMARK LIST
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection("users")
                    .doc(uid)
                    .collection("bookmarks")
                    .orderBy("time", descending: true)
                    .snapshots(),

                builder: (context, snapshot) {

                  if (snapshot.connectionState ==
                      ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (!snapshot.hasData ||
                      snapshot.data!.docs.isEmpty) {
                    return const Center(
                      child: Text(
                        "No bookmarks yet",
                        style: TextStyle(color: Colors.white),
                      ),
                    );
                  }

                  final docs = snapshot.data!.docs;

                  return ListView.builder(
                    itemCount: docs.length,
                    itemBuilder: (context, index) {

                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),

                        child: Row(
                          children: [

                            // LEFT COLOR STRIP
                            Container(
                              width: 6,
                              height: 80,
                              decoration: const BoxDecoration(
                                color: Colors.blue,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(14),
                                  bottomLeft: Radius.circular(14),
                                ),
                              ),
                            ),

                            Expanded(
                              child: ListTile(
                                leading: const Icon(
                                  Icons.bookmark,
                                  color: Colors.blue,
                                ),

                                title: Text(
                                  docs[index]['title'],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),

                                subtitle: Text(
                                  docs[index]['url'],
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),

                                trailing: IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                  onPressed: () {
                                    FirebaseFirestore.instance
                                        .collection("users")
                                        .doc(uid)
                                        .collection("bookmarks")
                                        .doc(docs[index].id)
                                        .delete();
                                  },
                                ),
                              ),
                            ),

                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),

          ],
        ),
      ),
    );
  }
}
