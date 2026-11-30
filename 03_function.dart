/*String great(String name ,int age ){
  return 'Hi $name , age $age';

}*/
String great({
  required String name , 
  int age = 18,

})=>'Hi $name , age $age';

void main  (){
  /*print(great('Atitep',21));
  print(great('Sumsu',30));*/
  print(great(age:21,name:'Atitep'));
}