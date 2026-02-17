import 'package:flutter/material.dart';


main(){
  runApp(const ShowInf());
}
class ShowInf extends StatefulWidget {
  const ShowInf({Key? key}) : super(key: key);

  @override
  State<ShowInf> createState() => _ShowInfState();
}

class _ShowInfState extends State<ShowInf> {
  List list = [];
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
}
Future<String> listData() async {
  var response = await http.get(Uri.http('10.0.2.2:80', 'emp'),
      headers: {"Accept": "application/json"});
  print('Response status: ${response.statusCode}');
  print('Response body: ${response.body}');
  setState(() {
    list = jsonDecode(response.body);
  });
  return "Success";
}

@override
void initState() {
  super.initState();
  listData();
}

@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: Text("DB Test"),
    ), // AppBar
    body: Center(
      child: ListView.builder(
        itemCount: list.length,
        itemBuilder: (BuildContext context, int index) {
          return Card(
            child: ListTile(
              title: Row(
                children: [
                  Expanded(child: Text(list[index]["name"])),
                  Expanded(child: Text(list[index]["email"])),
                ],
              ), // Row
              leading: Text(list[index]["id"].toString()),
              trailing: Wrap(
                spacing: 5,
                children: [
                  IconButton(
                    icon: Icon(Icons.edit, color: Colors.green),
                    onPressed: () {
                      Map data = {
                        'id': list[index]['id'],
                        'name': list[index]['name'],
                        'email': list[index]['email'],
                        'phone': list[index]['phone'],
                        'address': list[index]['address'],
                      };
                      _showedit(data);
                    },
                  ), // IconButton
                  IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: () => _showDel(list[index]["id"]),
                  ), // IconButton
                ],
              ), // Wrap
            ), // ListTile
          ); // Card
        }), // ListView.builder
    ), // Center
    floatingActionButton: FloatingActionButton(
      child: const Icon(Icons.add),
      onPressed: () {
        _addNewDialog();
      },
    ), // FloatingActionButton
  ); // Scaffold
}