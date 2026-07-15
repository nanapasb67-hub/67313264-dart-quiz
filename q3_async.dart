Future<int> fetchOrder(int orderId) async {

 if(orderId < 0 ) {
  throw Exception("รหัสคำสั่งซื้อไม่ถูกต้อง");

 }
return Future.delayed(Duration(seconds: 2),() => 7);
 
}
void main() async{
   print("เริ่มโหลดข้อมูล...");
   print("ได้รับออเดอร์ข้อมูล: $fetchOrder(orderId)");
   print("จบรายการ");
   print('---');
  try{
    int result = await fetchOrder(1);
    print("menu: $result");
  } catch(e){
    print("เกิดข้อผิดพลาด: Exception: รหัสคำสั่งซื้อไม่ถูกต้อง ");
  }finally{
    print("จบรายการ");
    print('---');
    await for (String name in trackOrder()) {
    print(name);
  }
  print("ติดตามสถานะเสร็จสิ้น");
}

  }
  Stream<String> trackOrder() async* {
  await Future.delayed(Duration(seconds: 1));
  yield 'รับออร์เดอร์แล้ว';
  await Future.delayed(Duration(seconds: 1));
  yield 'กำลังจัดทำ';
  await Future.delayed(Duration(seconds: 1));
  yield 'จัดส่งเรียบร้อย';
}
