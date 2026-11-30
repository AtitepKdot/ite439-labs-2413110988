void main(){
  final nums = [3,8,12,5];
  final price = [120,45,300];
  final score = [82,91,75,68];

  final total = nums.reduce((a,b)=>a+b);
  print(total);
  final sale = price.map((p)=>p*0.9).toList();
  print(sale);
  final passed = score.where((s)=>s>=80).toList();
  print(passed);
  // หาค่ามากสุดของตัวแปร num ที่เป็น (List) โดยใช้function reduce
  final maxV = nums.reduce((a,b)=> a>b? a:b);
  print(maxV);
  //ทำ Totalscore ให้คะแนนผลรวมทั้งหมด
  final total_score = score.reduce((a,b)=> a+b);
  print(total_score);
  // หาค่าเฉลี่ยของคะแนนทั้งหมด และแสดง console
  print((total_score / score.length).toStringAsFixed(2));
  
  
}
