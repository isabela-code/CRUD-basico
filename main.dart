import 'tarefa.dart';
import 'dart:io';

void main(){
    
    List<Tarefa> tarefas = [];
    bool adicionando = true;
    int acao = -1;
    print('Bem vindo ao novo crud');
    
    while(adicionando == true){
        print('1- Adicionar, 2 - Listar, 3- Concluir tarefa, 4- Deletar, 0 - Sair');
        
        acao = int.tryParse(stdin.readLineSync() ?? '') ?? -1;
        
        if(acao == 1){
            print('Qual seria a nova tarefa');
            String descricao = stdin.readLineSync() ?? '';
            final novaTarefa = Tarefa(descricao);
            tarefas.add(novaTarefa);
        }else if(acao == 2){
            for (int i = 0; i < tarefas.length; i++) {
                print('$i - ${tarefas[i].descricao} (Concluída: ${tarefas[i].concluida})');
            }
        }else if(acao == 3){
            print('Qual tarefa você quer concluir');
            for (int i = 0; i < tarefas.length; i++) {
                print('$i - ${tarefas[i].descricao} (Concluída: ${tarefas[i].concluida})');
            }
            int? concluindo = int.tryParse(stdin.readLineSync() ?? '');
            if (concluindo != null && concluindo >= 0 && concluindo < tarefas.length) {
                tarefas[concluindo].concluir();
                print('Sua tarefa foi concluida.');
            } else {
              print('Número inválido!');
            }
        }else if(acao == 4){
            print('Qual tarefa você quer deletar');
            for (int i = 0; i < tarefas.length; i++) {
                print('$i - ${tarefas[i].descricao} (Concluída: ${tarefas[i].concluida})');
            }
            int? deletar = int.tryParse(stdin.readLineSync() ?? '');
            if (deletar != null && deletar >= 0 && deletar < tarefas.length) {
                tarefas.removeAt(deletar);
                print('Sua tarefa foi deletada.');
            } else {
              print('Número inválido!');
            }
        }
        else if(acao == 0){
            adicionando = false;
        }
    }
}