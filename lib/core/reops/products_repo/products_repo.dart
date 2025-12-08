import 'package:dartz/dartz.dart';
import '../../errors/failure.dart';
import '../../../features/add_product/domain/entities/product_entity.dart';

abstract class ProductsRepo {
  Future<Either<Failure, void>> addProduct(ProductEntity productEntity);
}
