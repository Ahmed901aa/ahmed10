import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_app/AppTehme.dart';
import 'package:test_app/hateth_detail/hadeth_contant.dart';
import 'package:test_app/settings/settings_provider.dart';

class HadethDetail extends StatelessWidget {
 static String routeName ="/hadeth-screan";

  @override
  Widget build(BuildContext context) {
    HadethContant hadeth = ModalRoute.of(context)!.settings.arguments as HadethContant;
    
    return Container(  
      decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(Provider.of<SettingsProvider>(context).backgroundpath),
              fit: BoxFit.cover,
            ),
          ),
      child: Scaffold(
        appBar: AppBar(
          title: Text(hadeth.title),
        ),
        body: Container(
          padding: EdgeInsets.all(28),
          margin: EdgeInsets.all(49),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            color: Provider.of<SettingsProvider>(context).isdark
           
            ?AppTheme.dark
            :AppTheme.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                hadeth.title,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                height: 2,
                color: AppTheme.primaryColor,
              ),
              const SizedBox(height: 16),
              Expanded(
                child:
                 ListView.builder(
                  itemBuilder: (_, index) => Center(
                    child: Text(
                      hadeth.contant[index],
                      style: Theme.of(context).textTheme.titleLarge
                    ),
                  ),
                  itemCount: hadeth.contant.length,
                ),
              ),
            ],
          ),
        ),
      ),
      );
  }
}