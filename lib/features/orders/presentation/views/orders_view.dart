import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../core/helper_functions/get_order_dummy_data.dart';
import '../../../../core/services/get_it_service.dart';
import '../../domain/repos/orders_repo.dart';
import '../manger/fetch_ordres/fetch_orders_cubit.dart';
import '../manger/update_order/update_order_cubit.dart';
import 'widgets/orders_view_body.dart';
import 'widgets/update_order_builder.dart';

class OrdersView extends StatelessWidget {
  const OrdersView({super.key});
  static const routeName = 'orders';
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => FetchOrdersCubit(
            getIt.get<OrdersRepo>(),
          ),
        ),
        BlocProvider(
          create: (context) => UpdateOrderCubit(
            getIt.get<OrdersRepo>(),
          ),
        )
      ],
      child: Scaffold(
        appBar: AppBar(
          title: const Text('الطلبات'),
          centerTitle: true,
        ),
        body: const UpdateOrderBuilder(
          child: OrdersViewBodyBuilder(),
        ),
      ),
    );
  }
}

class OrdersViewBodyBuilder extends StatefulWidget {
  const OrdersViewBodyBuilder({
    super.key,
  });

  @override
  State<OrdersViewBodyBuilder> createState() => _OrdersViewBodyBuilderState();
}

class _OrdersViewBodyBuilderState extends State<OrdersViewBodyBuilder> {
  @override
  void initState() {
    context.read<FetchOrdersCubit>().fetchOrders();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FetchOrdersCubit, FetchOrdersState>(
      builder: (context, state) {
        if (state is FetchOrdersSuccess) {
          return OrdersViewBody(
            orders: state.orders,
          );
        } else if (state is FetchOrdersFailure) {
          return Center(
            child: Text(state.errMessage),
          );
        } else {
          return Skeletonizer(
              child: OrdersViewBody(
            orders: [getDummyOrder(), getDummyOrder()],
          ));
        }
      },
    );
  }
}
