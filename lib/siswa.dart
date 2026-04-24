import 'package:flutter/material.dart';

class SiswaPage extends StatelessWidget {

  final List<Map<String, String>> dataSiswa = [
    {"nama": "Kurniawan", "nilai": "85"},
    {"nama": "Budi Raharjo", "nilai": "90"},
    {"nama": "Citra Lestari", "nilai": "78"},
    {"nama": "Eko Dewi", "nilai": "92"},
    {"nama": "Dian Susanti", "nilai": "70"},
    {"nama": "Achmad Solihin", "nilai": "80"},
    {"nama": "Abdul Sukur", "nilai": "90"}
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Data Siswa"),
      ),
      body: ListView.builder(
        itemCount: dataSiswa.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.all(8),
            child: ListTile(
              leading: CircleAvatar(
                child: Text(dataSiswa[index]["nama"]![0]),
              ),
              title: Text(dataSiswa[index]["nama"]!),
              subtitle: Text("Nilai: ${dataSiswa[index]["nilai"]}"),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(onPressed: (){
                    //no action, just for display
                  }, 
                  icon: Icon(Icons.edit)),
                  IconButton(onPressed: (){
                    //no action, just for display
                  }, 
                  icon: Icon(Icons.delete))
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}