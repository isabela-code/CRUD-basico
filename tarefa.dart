class Tarefa{
    
    String descricao;
    bool concluida = false;
    
    Tarefa(this.descricao);
    
    void concluir(){
        concluida = true;
    }
}