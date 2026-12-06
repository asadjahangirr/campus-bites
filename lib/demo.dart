import 'package:material_ui/material_ui.dart';

class Cafe {
  const Cafe(
    this.id,
    this.name,
    this.location,
    this.image,
    this.open,
    this.minutes,
  );

  final String id;
  final String name;
  final String location;
  final String image;
  final bool open;
  final int minutes;
}

class Food {
  const Food(
    this.name,
    this.description,
    this.category,
    this.price,
    this.image, {
    this.halfPrice,
  });

  final String name;
  final String description;
  final String category;
  final int price;
  final String image;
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

const cafes = [
  Cafe('MH', 'Majeed Huts', 'Near the basketball ground', 'spread', true, 15),
  Cafe('BH', 'Bio Huts', 'Near the IT department', 'roll', true, 12),
  Cafe('LC', 'Library Café', 'Next to the main library', 'chai', false, 0),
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

class DemoSession extends ChangeNotifier {
  String name = 'Jensen Huang';
  String email = 'student@university.edu.pk';
  bool notifications = true;
  int tab = 0;
  static const serviceFee = 2;

  final cart = <CartLine>[];
  final orders = <DemoOrder>[
    DemoOrder(
      6767,
      cafes[0],
      209,
      'In 10 min',
      'Cash on pickup',
      OrderStage.preparing,
      'Today, 12:00 pm',
    ),
    DemoOrder(
      412,
      cafes[1],
      177,
      '12:30 pm',
      'Cash on pickup',
      OrderStage.cancelled,
      'Yesterday, 12:30 pm',
    ),
  ];

  int get count => cart.fold(0, (sum, line) => sum + line.quantity);
  int get subtotal =>
      cart.fold(0, (sum, line) => sum + line.unitPrice * line.quantity);
  int get total => subtotal + (cart.isEmpty ? 0 : serviceFee);
  Cafe? get cartCafe => cart.isEmpty ? null : cart.first.cafe;

  Iterable<DemoOrder> get active =>
      orders.where((order) => order.stage.index < OrderStage.completed.index);
  Iterable<DemoOrder> get past =>
      orders.where((order) => order.stage.index >= OrderStage.completed.index);

  void selectTab(int index) {
    tab = index;
    notifyListeners();
  }

  void updateProfile(String newName, String newEmail) {
    if (newName.trim().isNotEmpty) name = newName.trim();
    if (newEmail.trim().isNotEmpty) email = newEmail.trim();
    notifyListeners();
  }

  void setNotifications(bool enabled) {
    notifications = enabled;
    notifyListeners();
  }

  void add(
    Cafe cafe,
    Food food,
    String size,
    String note,
    int quantity, {
    bool replaceCart = false,
  }) {
    if (replaceCart) cart.clear();
    final price = size == 'Half' ? (food.halfPrice ?? food.price) : food.price;
    for (final line in cart) {
      if (line.food == food &&
          line.cafe == cafe &&
          line.size == size &&
          line.note == note) {
        line.quantity += quantity;
        notifyListeners();
        return;
      }
    }
    cart.add(CartLine(food, cafe, size, note, price, quantity));
    notifyListeners();
  }

  void setQuantity(CartLine line, int quantity) {
    if (quantity < 1) {
      cart.remove(line);
    } else {
      line.quantity = quantity;
    }
    notifyListeners();
  }

  DemoOrder? placeOrder(String pickup, String payment) {
    final cafe = cartCafe;
    if (cafe == null) return null;
    final order = DemoOrder(
      orders.first.id + 1,
      cafe,
      total,
      pickup,
      payment,
      OrderStage.placed,
      'Just now',
    );
    orders.insert(0, order);
    cart.clear();
    notifyListeners();
    return order;
  }
}

class SessionScope extends InheritedNotifier<DemoSession> {
  const SessionScope({
    super.key,
    required DemoSession session,
    required super.child,
  }) : super(notifier: session);

  static DemoSession of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<SessionScope>()!.notifier!;
}

void openPage(BuildContext context, Widget page) {
  Navigator.of(context).push<void>(MaterialPageRoute(builder: (_) => page));
}

void openTab(BuildContext context, int index) {
  SessionScope.of(context).selectTab(index);
  Navigator.of(context).popUntil((route) => route.isFirst);
}
