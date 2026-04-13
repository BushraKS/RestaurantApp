import 'dart:convert';
import 'dart:io';

class ApiClient {
  static final Map<String,String> headers = {
    "Accept-Charset": "UTF-8",
    "Accept": "application/json",
    "Content-Type": "application/json",
    "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:127.0) Gecko/20100101 Firefox/127.0",
    "auth":
        "Y8FyZBClwGhrOYaq1sOi5Kr+vqgI9ZUlRWuqzVaqljqSzejGXrxD158TZ0fSbJWbugCpYXu8w6PeRSpZjgZJ+Vur1B0ktJDByxpgVdweAJ+4CO1YQ5DltkgFjk+TmgmTmFNc/IwFAVGBtu2kCeWVZUf7t5A/dKkQUdCBdfkJaVkYHQRbM+ekxvpVLWsrBp8wLsM12O2UJiy01EMd7MlUUyErdT9K9+047LTgMTZXs5fiKkPP1GJKx7BjAjMIIF7Mf3k1Z6BQZ0bv/+orMLaGYbpoRvClPdEpRV23pZfeTqE=",
    "sessiontoken": ""
  };

  Future<dynamic> get(String url) async{
    final client = HttpClient();
    try{
      final request = await client.getUrl(Uri.parse(url));

      headers.forEach((key, value){
        request.headers.set(key, value);
      });

      final response = await request.close();

      final responseBody = await response.transform(utf8.decoder).join();

      if(response.statusCode==200){
        return jsonDecode(responseBody);
      }else{
        throw Exception("API Error: ${response.statusCode}");
      }

    }catch(e){
      throw Exception("Network error: $e");
    }finally{
      client.close();
    }
  }

  Future<dynamic> post(String url, Map body) async{
    final client = HttpClient();

   try{
     final request = await client.postUrl(Uri.parse(url));

    headers.forEach((key,value){
      request.headers.set(key, value);
    });

    request.write(jsonEncode(body));

    final response = await request.close();

    final responseBody = await response.transform(utf8.decoder).join();

    if(response.statusCode==200){
      return jsonDecode(responseBody); 
    }else{
      throw Exception("API Error: ${response.statusCode}");
    }
   }catch(e){
    throw Exception(e);
   }finally{
    client.close();
   }
  }
}