import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
void main()=>runApp(const Zad());
const gold=Color(0xffe9c575), green=Color(0xff052b21);
class Zad extends StatelessWidget {
 const Zad({super.key});
 @override Widget build(BuildContext context)=>MaterialApp(debugShowCheckedModeBanner:false,title:'زاد الصائم',locale:const Locale('ar'),supportedLocales:const [Locale('ar')],localizationsDelegates:GlobalMaterialLocalizations.delegates,theme:ThemeData.dark().copyWith(scaffoldBackgroundColor:green,colorScheme:const ColorScheme.dark(primary:gold,surface:Color(0xff123d30))),home:const Home());
}
const names=['القرآن الكريم','مواقيت الصلاة','الأذكار','المسبحة','القبلة','باب الخير','الإمساكية','الأدعية','عباداتي','ختمة القرآن','الإعدادات'];
const icons=[Icons.menu_book,Icons.access_time,Icons.nights_stay,Icons.fingerprint,Icons.explore,Icons.volunteer_activism,Icons.calendar_month,Icons.favorite_border,Icons.checklist,Icons.auto_stories,Icons.settings];
class Home extends StatelessWidget {
 const Home({super.key});
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('زاد الصائم',style:TextStyle(color:gold)),centerTitle:true),body:SafeArea(child:ListView(padding:const EdgeInsets.all(16),children:[
 Container(padding:const EdgeInsets.all(24),decoration:BoxDecoration(gradient:const RadialGradient(colors:[Color(0xff245c43),green]),border:Border.all(color:gold),borderRadius:const BorderRadius.vertical(top:Radius.circular(90),bottom:Radius.circular(20))),child:const Column(children:[Icon(Icons.nights_stay,size:80,color:gold),Text('رمضان كريم',style:TextStyle(fontSize:34,color:gold)),Text('اللهم بلغنا رمضان'),Text('عطاء بلا مقابل')])),
 const SizedBox(height:16),const Card(child:Padding(padding:EdgeInsets.all(20),child:Text('مواقيت الإفطار والسحور قيد التطوير',textAlign:TextAlign.center))),
 GridView.builder(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),itemCount:names.length,gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:3,crossAxisSpacing:8,mainAxisSpacing:8),itemBuilder:(c,i)=>Material(color:const Color(0xff123d30),shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(16),side:const BorderSide(color:gold)),child:InkWell(borderRadius:BorderRadius.circular(16),onTap:()=>Navigator.push(c,MaterialPageRoute(builder:(_)=>ToolPage(index:i))),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[Icon(icons[i],color:gold,size:32),const SizedBox(height:8),Text(names[i],textAlign:TextAlign.center)])))),
 const Card(child:Padding(padding:EdgeInsets.all(20),child:Column(children:[Text('آية اليوم',style:TextStyle(color:gold)),Text('وَأَن تَصُومُوا خَيْرٌ لَّكُمْ إِن كُنتُمْ تَعْلَمُونَ',textAlign:TextAlign.center,style:TextStyle(fontSize:20)),Text('البقرة: 184')])))])));
}
class ToolPage extends StatefulWidget{
 final int index;const ToolPage({super.key,required this.index});
 @override State<ToolPage> createState()=>_ToolPageState();
}
class _ToolPageState extends State<ToolPage>{
 SharedPreferences? prefs;int count=0;final tasks=['الصلاة','الصيام','الورد القرآني','الصدقة','قيام الليل'];final done=<int,bool>{};
 String key(int i){final d=DateTime.now();return 'habit-${d.year}-${d.month}-${d.day}-$i';}
 @override void initState(){super.initState();load();}
 Future<void> load() async {final p=await SharedPreferences.getInstance();if(!mounted)return;setState((){prefs=p;count=p.getInt('tasbih')??0;for(int i=0;i<tasks.length;i++){done[i]=p.getBool(key(i))??false;}});}
 void change(int n){setState(()=>count=n);prefs?.setInt('tasbih',n);}
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:Text(names[widget.index],style:const TextStyle(color:gold))),body:SafeArea(child:ListView(padding:const EdgeInsets.all(20),children:[
 if(widget.index==3)...[const Center(child:Text('سبحان الله',style:TextStyle(fontSize:28))),Center(child:Text('$count',style:const TextStyle(fontSize:80,color:gold))),FilledButton(onPressed:prefs==null?null:()=>change(count+1),child:const Text('تسبيح')),TextButton(onPressed:prefs==null?null:()=>change(0),child:const Text('تصفير'))]
 else if(widget.index==8)...[for(int i=0;i<tasks.length;i++)CheckboxListTile(title:Text(tasks[i]),value:done[i]??false,onChanged:prefs==null?null:(v){setState(()=>done[i]=v??false);prefs?.setBool(key(i),v??false);})]
 else if(widget.index==5)...[for(final s in ['إطعام صائم','صلة الرحم','مساعدة المحتاجين','لا يجمع التطبيق أي أموال'])Card(child:ListTile(title:Text(s)))]
 else if(widget.index==10)const Text('مجاني بلا إعلانات أو تسجيل. تحفظ بيانات العبادات محلياً.')
 else const Text('هذا القسم قيد التطوير والمراجعة.',textAlign:TextAlign.center)
 ])));
}
