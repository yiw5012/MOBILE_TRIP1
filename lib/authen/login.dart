import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:my_first_app/authen/register.dart';
import 'package:my_first_app/config/config.dart';
import 'package:my_first_app/model/req/post_login_req.dart';
import 'package:my_first_app/model/res/post_login_res.dart';
import 'package:my_first_app/pages/trip.dart';

import 'package:http/http.dart' as http;

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => LloginPageState();
}

class LloginPageState extends State<LoginPage> {
  String url = '';

  TextEditingController phoneNoCtl = TextEditingController();
  TextEditingController passwordCtl = TextEditingController();

  @override
  void initState() {
    super.initState();
    Configuration.getConfig().then((config) {
      url = config['apiEndpoint'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login Page"),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.network(
                "https://th.bing.com/th/id/R.4a10cc5456ddb0170e461fc60b002a98?rik=E49HgzWnOvklZw&riu=http%3a%2f%2fbeddingnewsnow.com%2fwp-content%2fuploads%2f2024%2f06%2fphotos.png&ehk=Ko4PmfmN7jF%2baqhjYS9ihVYeD80x8yXuvld9vSOUIo8%3d&risl=&pid=ImgRaw&r=0",
                width: 500,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [Text("หมายเลขโทรศัพท์")],
                ),
              ),
              TextField(
                keyboardType: TextInputType.phone,
                controller: phoneNoCtl,
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderSide: BorderSide(width: 1)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [Text("รหัสผ่าน")],
                ),
              ),
              TextField(
                keyboardType: TextInputType.visiblePassword,
                controller: passwordCtl,
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderSide: BorderSide(width: 1)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Registerpage(),
                          ),
                        );
                      },
                      child: Text("ลงทะเบียนใหม่"),
                    ),
                    FilledButton(onPressed: login, child: Text("เข้าสู่ระบบ")),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  login() async {
    CustomerLoginPostRequest req = CustomerLoginPostRequest(
      phone: phoneNoCtl.text,
      password: passwordCtl.text,
    );
    var res = await http.post(
      Uri.parse('$url/customers/login'),
      headers: {"Content-Type": "application/json; charset=utf-8"},
      body: customerLoginPostRequestToJson(req),
    );
    CustomerLoginPostResponse customerLoginPostResponse =
        customerLoginPostResponseFromJson(res.body);
    log(customerLoginPostResponse.customer.fullname);
    log(customerLoginPostResponse.customer.email);
    log(customerLoginPostResponse.customer.idx.toString());
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            TripsPages(cid: customerLoginPostResponse.customer.idx),
      ),
    );
  }
}
