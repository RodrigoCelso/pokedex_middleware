import 'package:flutter/material.dart';
import 'package:pokedex_middleware/services/dio_client.dart';
import 'package:pokedex_middleware/services/pokemon_api.dart';

const int textAreaSize = 6;

class LabPage extends StatefulWidget {
  const new({super.key});

  @override
  State<LabPage> createState() => _LabPageState();
}

class _LabPageState extends State<LabPage> {
  final _detailController = TextEditingController();
  final _responseController = TextEditingController();
  final _responseScrollController = ScrollController();

  PokemonApi api = PokemonApi(dio: buildDioClient());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Lab'),
      ),
      body: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.all(12),
            child: Column(
              spacing: 10,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextFormField(
                  controller: _detailController,
                  decoration: InputDecoration(
                    label: Text('Detail'),
                    border: OutlineInputBorder(),
                    hintText: 'Pokemon name...',
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 10,
                  children: [
                    FilledButton(
                      onPressed: () async {
                        var list = await api.getList(limit: 10, offset: 0);
                        _responseController.text = list.toString();
                      },
                      child: Text('getList'),
                    ),
                    FilledButton(
                      onPressed: () async {
                        var detail = await api.getDetail(
                          _detailController.text,
                        );
                        _responseController.text = detail.toString();
                      },
                      child: Text('getDetail'),
                    ),
                  ],
                ),
                TextField(
                  readOnly: false,
                  showCursor: false,
                  controller: _responseController,
                  scrollController: _responseScrollController,
                  keyboardType: TextInputType.none,
                  minLines: textAreaSize, // The field will be at least 4 lines high initially
                  maxLines: textAreaSize, // Fixed height; content beyond this scrolls internally
                  decoration: InputDecoration(
                    hintText: "",
                    border: OutlineInputBorder(), // Gives it a traditional text area box look
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
