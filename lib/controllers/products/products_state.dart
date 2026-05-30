part of 'products_bloc.dart';

 class ProductsState {
   bool isloading;
   List<Products> ?plist;
   String? ErrMsg;

   ProductsState({required this.isloading, required this.plist, this.ErrMsg});

   ProductsState copyWith({bool ?isloading,List<Products>? plist,String? ErrMsg}){
        return ProductsState(isloading: isloading??this.isloading,plist: plist??this.plist,ErrMsg: ErrMsg??this.ErrMsg);

     }

}

final class ProductsInitial extends ProductsState {
  ProductsInitial({required super.isloading, required super.plist});
}
