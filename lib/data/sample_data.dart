//collaboration with Asad
class Cafe {
  const Cafe(
    this.id,
    this.name,
    this.location,
    this.open,
    this.minutes, {
    this.favorite = false,
  });

  final String id;
  final String name;
  final String location;
  final bool open;
  final int minutes;
  final bool favorite;

  String get initials => id.length <= 2
      ? id
      : name
            .split(RegExp(r'\s+'))
            .take(2)
            .map((word) => String.fromCharCode(word.runes.first).toUpperCase())
            .join();

  Cafe copyWith({String? name, String? location, bool? favorite}) => Cafe(
    id,
    name ?? this.name,
    location ?? this.location,
    open,
    minutes,
    favorite: favorite ?? this.favorite,
  );
}

class Food {
  const Food(
    this.name,
    this.description,
    this.category,
    this.price,
    this.id, {
    this.halfPrice,
  });

  final String name;
  final String description;
  final String category;
  final int price;
  final String id;
  final int? halfPrice;
}

class CartLine {
  CartLine(
    this.food,
    this.cafe,
    this.size,
    this.note,
    this.unitPrice,
    this.quantity,
  );

  final Food food;
  final Cafe cafe;
  final String size;
  final String note;
  final int unitPrice;
  int quantity;
}

enum OrderStage {
  placed('Placed'),
  preparing('Preparing'),
  ready('Ready for pickup'),
  pickedUp('Picked up'),
  completed('Completed'),
  cancelled('Cancelled');

  const OrderStage(this.label);
  final String label;
}

class DemoOrder {
  const DemoOrder(
    this.id,
    this.cafe,
    this.total,
    this.pickup,
    this.payment,
    this.stage,
    this.dateLabel,
  );

  final int id;
  final Cafe cafe;
  final int total;
  final String pickup;
  final String payment;
  final OrderStage stage;
  final String dateLabel;
}

const sampleCafes = [
  Cafe('MH', 'Majeed Huts', 'Near the basketball ground', true, 15),
  Cafe('BH', 'Bio Huts', 'Near the IT department', true, 12),
  Cafe('LC', 'Library Café', 'Next to the main library', false, 0),
];

const menus = <String, List<Food>>{
  'MH': [
    Food('Chai', 'Slow-brewed doodh patti', 'Drinks', 30, 'chai'),
    Food('Aloo Naan', 'Potato-stuffed naan with raita', 'Snacks', 125, 'naan'),
    Food(
      'Chicken Biryani',
      'Spiced rice with tender chicken',
      'Meals',
      300,
      'biryani',
      halfPrice: 170,
    ),
    Food(
      'Aloo Bhujia',
      'Spiced potatoes with fresh coriander',
      'Meals',
      330,
      'bhujia',
      halfPrice: 190,
    ),
    Food(
      'Chicken Roll',
      'Grilled chicken in flaky paratha',
      'Snacks',
      147,
      'roll',
    ),
  ],
  'BH': [
    Food(
      'Chicken Roll',
      'Grilled chicken in flaky paratha',
      'Snacks',
      147,
      'roll',
    ),
    Food('Chai', 'Slow-brewed doodh patti', 'Drinks', 30, 'chai'),
  ],
};

String money(int amount) => 'Rs $amount';

final sampleOrders = <DemoOrder>[
  DemoOrder(
    6767,
    sampleCafes[0],
    209,
    'In 10 min',
    'Cash on pickup',
    OrderStage.preparing,
    'Today, 12:00 pm',
  ),
  DemoOrder(
    412,
    sampleCafes[1],
    177,
    '12:30 pm',
    'Cash on pickup',
    OrderStage.cancelled,
    'Yesterday, 12:30 pm',
  ),
];
