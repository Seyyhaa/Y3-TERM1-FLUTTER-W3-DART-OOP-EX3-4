//Online SHOP
enum DeliveryType {delivered, pickUp}

class Product{
  String _productName;
  double _price;

  Product(this._productName,this._price);

  String get productName => _productName;
  double get price => _price;
}


class Order{
  List<Product> _product;
  List<DeliveryType>  deliveryOpt;
  Address? deliveryAddress;

  Order(this._product,this.deliveryOpt,this.deliveryAddress);

  List<Product> get product => _product;


  double totalPrice(){
    double total = 0;
    for (var s in _product){
      total += s._price;
    }
    return total;
  }

}


class Address{
  String _city;
  String _street;
  int _zipCode;


  Address(this._city,this._street,this._zipCode);

String get city => _city;
String get street => _street;
int get zipCode => _zipCode;

}

void main() {
  
  var phone = Product("Phone", 500);
  var charger = Product("Charger", 50);
  var caseItem = Product("Case", 30);

 
  var deliveryAddress = Address("Phnom Penh", "Street 123", 12000);


  var order1 = Order(
    [phone, charger, caseItem],           
    [DeliveryType.delivered],            
    deliveryAddress                     
  );

 
  print("Total price for order1: \$${order1.totalPrice()}"); 

  
  var order2 = Order(
    [phone, caseItem],
    [DeliveryType.pickUp],
    null
  );

  print("Total price for order2: \$${order2.totalPrice()}"); 

  print("\nOrder1 Details:");
  for (var product in order1._product) {
    print("- ${product.productName}: \$${product._price}");
  }
  print("Delivery option: ${order1.deliveryOpt[0]}");
  if (order1.deliveryAddress != null) {
    print("Address: ${order1.deliveryAddress!.street}, ${order1.deliveryAddress!.city}, ZIP: ${order1.deliveryAddress!.zipCode}");
  }
}


