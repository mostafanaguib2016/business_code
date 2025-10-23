import 'package:bussiness_code/presentation/features/main/bloc/card_bloc.dart';
import 'package:bussiness_code/presentation/features/main/bloc/card_event.dart';
import 'package:bussiness_code/presentation/features/main/bloc/card_state.dart';
import 'package:bussiness_code/presentation/features/main/main_appbar.dart';
import 'package:bussiness_code/presentation/resources/color_manager.dart';
import 'package:bussiness_code/presentation/resources/routes_manager.dart';
import 'package:bussiness_code/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      extendBody: true,
      body: SafeArea(
        child: Column(
          children: [
            const MainAppbar(),
            BlocBuilder<CardBloc, CardState>(
              builder: (context,state){
                if (state.loading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state.cards.isEmpty) {
                  return const Center(child: Text('No cards added yet.'));
                }
                return Expanded(
                  child: ListView.builder(
                    itemCount: state.cards.length,
                    itemBuilder: (context, index) {
                      final card = state.cards[index];
                      return Card(
                        margin:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        child: ListTile(
                          leading: const Icon(Icons.credit_card),
                          title: Text(card.name),
                          subtitle: Text(card.title),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              context.read<CardBloc>()
                                  .add(DeleteCardRequested(card));
                            },
                          ),
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              Routes.cardDetails,
                              arguments: card,
                            );
                          },
                        ),
                      );
                    },
                  ),
                );

              },
            ),
          ],
        ),
      ),
      floatingActionButton: GestureDetector(
        onTap: (){
          Navigator.pushNamed(context, Routes.addCard);
        },
        child: Container(
          width: AppSizes.s60,
          height: AppSizes.s60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: ColorManager.primary,
          ),
          child: Icon(Icons.camera_alt_outlined,color: ColorManager.white,),
        ),
      ),
    );
  }
}
