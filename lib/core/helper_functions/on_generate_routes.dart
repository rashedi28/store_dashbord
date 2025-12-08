import 'package:flutter/material.dart';

import '../../features/add_product/presentation/views/add_product_view.dart';
import '../../features/dashbord/views/dashbord_view.dart';
import '../../features/orders/presentation/views/orders_view.dart';

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case DashbordView.routeName:
      return MaterialPageRoute(builder: (context) => const DashbordView());
    case AddProductView.routeName:
      return MaterialPageRoute(builder: (context) => const AddProductView());
    case OrdersView.routeName:
      return MaterialPageRoute(builder: (context) => const OrdersView());
    default:
      return MaterialPageRoute(builder: (context) => const Scaffold());
  }
}
