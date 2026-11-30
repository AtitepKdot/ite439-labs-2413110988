/*String tag(
  {required String name , 
  String grade = 'B',  }){
    return '$name ($grade)';
}

void main(){
  print(tag(name: 'Atitep',grade: 'A++'));
  print(tag(name: 'Mint'));
  print(tag(grade: 'C+',name: 'Beam'));
}*/

String tag({
  required String name , 
  String grade = 'A',

})=>'Hi $name , grade $grade';

double area (double w , double h) => w*h;
bool isPass(int score)=> score>=50;


void main(){
  print(isPass(72));
  print(area(3,4));
  print(tag(name:'Atitep' , grade:'A'));
  print(tag(name: 'Mint'));
  print(tag(grade: 'C+',name: 'Beam'));
}