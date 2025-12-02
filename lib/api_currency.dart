import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiCurrencyPage extends StatefulWidget {
  const ApiCurrencyPage({super.key});

  @override
  State<ApiCurrencyPage> createState() => _ApiCurrencyPageState();
}

class _ApiCurrencyPageState extends State<ApiCurrencyPage> {
  final TextEditingController _date = TextEditingController();
  final TextEditingController _code = TextEditingController();

  bool _loading = false;
  String? _error;
  List<dynamic> _result = [];

  Future<void> _fetch() async {
    setState(() {
      _loading = true;
      _error = null;
      _result = [];
    });

    final date = _date.text.trim();
    final code = _code.text.trim().toUpperCase();

    String url;

    if (code.isEmpty || code == "ALL") {
      url = date.isNotEmpty
          ? "https://cbu.uz/ru/arkhiv-kursov-valyut/json/all/$date/"
          : "https://cbu.uz/ru/arkhiv-kursov-valyut/json/";
    } else {
      url = date.isNotEmpty
          ? "https://cbu.uz/ru/arkhiv-kursov-valyut/json/$code/$date/"
          : "https://cbu.uz/ru/arkhiv-kursov-valyut/json/$code/";
    }

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data is List) {
          setState(() => _result = data);
        } else if (data is Map) {
          setState(() => _result = [data]);
        }
      } else {
        setState(() => _error = "Error: ${response.statusCode}");
      }
    } catch (e) {
      setState(() => _error = "Error: $e");
    } finally {
      setState(() => _loading = false);
    }
  }

  String _getName(Map item) {
    return item["CcyNm_RU"] ??
        item["CcyNm_EN"] ??
        item["CcyNm_UZ"] ??
        item.toString();
  }

  String _getCode(Map item) {
    return item["Ccy"] ?? "";
  }

  String _getRate(Map item) {
    return item["Rate"] ?? "";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("CBU Currency Rates")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _date, decoration: const InputDecoration(labelText: "Date (YYYY-MM-DD)")),
            const SizedBox(height: 10),
            TextField(controller: _code, decoration: const InputDecoration(labelText: "Currency code (USD, ALL, etc.)")),
            const SizedBox(height: 10),

            ElevatedButton(onPressed: _fetch, child: const Text("Fetch")),

            const SizedBox(height: 20),

            if (_loading) const CircularProgressIndicator(),
            if (_error != null)
              Text(_error!, style: const TextStyle(color: Colors.red)),

            if (!_loading && _error == null)
              Expanded(
                child: ListView.separated(
                  itemCount: _result.length,
                  separatorBuilder: (_, __) => const Divider(),
                  itemBuilder: (context, i) {
                    final item = _result[i];
                    return ListTile(
                      title: Text(_getName(item)),
                      subtitle: Text(
                        "Code: ${_getCode(item)} | Rate: ${_getRate(item)} UZS",
                      ),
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
