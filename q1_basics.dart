void main(){
  final String shopName = "Dart Cafe";
const double vatRate = 0.7;

print("ร้าน: $shopName");
print("อัตราภาษี (vatRate): $vatRate");
print('---');

List<String> categories =['เครื่องดื่ม', 'ของคาว', 'ของหวาน'];
print('หมวดเมนู: ${categories}');
 Map<String, int> categories1 = {
  'banana cake ': 59,
  'coffee' : 40,
  'milk shake' : 65,
  'water' : 10,
 };
 print('จำนวนเมนูทั้งหมด: ${categories1.length} รายการ');
 print('ราคากาแฟ:${categories1['coffee']} บาท');
 print('---');
  
  for (var entry in categories1.entries) {
    if (entry.value > 50) {
      print('เมนูราคาตั้งแต่ 50 บาทขึ้นไป: ${entry.key} : ${entry.value}');
    }

  }
}
void calcTotal(){
 // int price = 174;
  //int qty = (price * qty * discount) * (1 + vatRate);
  //print('ยอดสุทธิ(ไม่มีส่วนลด): $price');

}