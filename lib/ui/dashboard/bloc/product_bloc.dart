import 'package:ecomarce_app/data/model/product_models/product_model.dart';
import 'package:ecomarce_app/data/repojitry/product_repo.dart';
import 'package:ecomarce_app/ui/dashboard/bloc/product_event.dart';
import 'package:ecomarce_app/ui/dashboard/bloc/product_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductBloc extends Bloc<ProductEvent , ProductState> {
  ProductRepository productRepository;

  ProductBloc({required this.productRepository}) : super(ProductInitialState()) {
    on<ProductFetchEvent>((event , emit) async{
      emit(ProductLoadingState());

      try{
        dynamic mData = await productRepository.fetchProduct();

        if(mData['status']){

          ProductDataModels productDataModels = ProductDataModels.fromJson(mData);
          emit(ProductLoadedState(allProducts: productDataModels.data ?? []));

        }else {
          emit(ProductErrorState(errorMsg: mData['message']));
        }

      }catch (e){
        emit(ProductErrorState(errorMsg: e.toString()));
      }

    });
  }
}