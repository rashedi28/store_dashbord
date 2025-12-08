import 'package:dartz/dartz.dart';
import 'package:store_dashbord/core/errors/failure.dart';
import '../../../../core/enums/order_enum.dart';
import '../entities/data/models/order_entity.dart';

abstract class OrdersRepo {
  Stream<Either<Failure, List<OrderEntity>>> fetchOrders();

  Future<Either<Failure, void>> updateOrder(
      {required OrderStatusEnum status, required String orderID});
}
