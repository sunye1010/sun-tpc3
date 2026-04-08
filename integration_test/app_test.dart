import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';
import 'package:my_first_app/main.dart';

void main() {

  // TESTE 1: Nenhum perfil selecionado
  patrolWidgetTest('Cenário: Erro ao clicar sem perfil', ($) async {
    await $.pumpWidgetAndSettle(const MyApp());
    await $('Confirmar').tap();
    await $(RegExp(r'Por favor, selecione um perfil', caseSensitive: false)).waitUntilVisible(); // garatir que o teste encontra a frase
    expect($('Por favor, selecione um perfil'), findsOneWidget);
    await Future.delayed(const Duration(seconds: 2));
  });
  
  // TESTE 2: ALUMNA
  patrolWidgetTest('Cenário: Perfil Alumna', ($) async {
    await $.pumpWidgetAndSettle(const MyApp());
    await $('Alumna').tap();
    await $('Confirmar').tap();
    await $(RegExp(r'Sucesso.*Alumna', caseSensitive: false)).waitUntilVisible();
  });

  // TESTE 2: ESTUDANTE SECUNDÁRIO
  patrolWidgetTest('Cenário: Perfil Estudante Secundário', ($) async {
    await $.pumpWidgetAndSettle(const MyApp());
    await $('Estudante Secundário').tap(); 
    await $('Confirmar').tap();
    await $(RegExp(r'Sucesso.*Secundário', caseSensitive: false)).waitUntilVisible();
  });

  // TESTE 3: ESTUDANTE UNIVERSITÁRIA
  patrolWidgetTest('Cenário: Perfil Estudante Universitária', ($) async {
    await $.pumpWidgetAndSettle(const MyApp());
    await $('Estudante Universitária').tap(); 
    await $('Confirmar').tap();
    await $(RegExp(r'Sucesso.*Universitária', caseSensitive: false)).waitUntilVisible();
  });
}