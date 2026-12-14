import '../../L01/week01.dart';

class Product {
 //fields 
 final String id;
 final String name;
 final double price;
 final int stock;

 //Constructor
 Product({
  required this.id,
  required this.name,
  required this.price,
  this.stock = 0,
  

  


 });
 String shippingLabel() {
    return price >= 1000 ?'ส่งฟรั':'ค่าส่ง 50 บาท';
    
  }
 @override
 String toString() => 'Product($id) $name ${price.toStringAsFixed(2)} บาท';
    
  bool get isInstock => stock >0;

  String get pricewithvat =>(price *1.07).toStringAsFixed(2);

}//end of Class Product

class Book extends Product{
  final String author;
  
  Book({
    required super.id,
    required super.name,
    required super.price,
    super.stock,
    required this.author,
  });

  @override
  String toString() => 'ส่งฟรีทุกกรณี';
  
}//End of class Book

void main() {
  //กำหนด object เพือเรียกใช้ Fields จาก class Product
  final mouse = Product(id: 'p1', name: 'Lenovo', price: 590);
  final laptop = Product(id: 'p2', name: 'Asus', price: 32900, stock: 5);
  
//แสดงผลข้อมูลประจำ object
print(mouse.name);
print(laptop.price);

print(mouse);
print(laptop.shippingLabel());

print(mouse.isInstock);
print(laptop.pricewithvat);

// กำหนด object class Book
final book = Book(id: 'b1', name: 'เรียน Flutter ง่ายนิดเดียว', price: 450, author: 'สุดลหล่อ');

print(book.isInstock);

final cart = <Product>{mouse,laptop,book};
for(final item in cart){
  print('${item.name}-> ${item.shippingLabel()}');
}
}//end of Main method