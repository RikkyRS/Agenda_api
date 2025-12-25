require_relative 'storage'

class Agenda
  VALIDO_TELEFONE = /\A\d{4,5}-\d{4}\z/

  def initialize
    @contatos = []
  end

  def adicionar_contato_manual(nome, telefone)
    return false if telefone_invalido?(telefone)
    return false if telefone_duplicado?(telefone)
    return false if nome_duplicado?(nome)

    id = @contatos.empty? ? 1 : @contatos.max_by { |c| c[:id] }[:id] + 1
    @contatos << { id: id, nome: nome, telefone: telefone }
    Storage.salvar(@contatos)
    true
  end

  def atualizar_contato_manual(id, novo_nome = nil, novo_telefone = nil)
    contato = @contatos.find { |c| c[:id] == id }
    return false unless contato
  
    if novo_telefone && telefone_duplicado?(novo_telefone, id)
      return false
    end

    contato[:nome] = novo_nome if novo_nome && !novo_nome.empty?
    contato[:telefone] = novo_telefone if novo_telefone && !novo_telefone.empty?
    Storage.salvar(@contatos)
    true
  end

  def listar_contatos_manual
    @contatos
  end

  def remover_contato_manual(id)
    contato = @contatos.find { |c| c[:id] == id }
    return false unless contato

    @contatos.delete(contato)
    Storage.salvar(@contatos)
    true
  end

  private

  def telefone_invalido?(telefone)
    !(telefone =~ VALIDO_TELEFONE)
  end

  def telefone_duplicado?(telefone, id = nil)
    @contatos.any? { |c| c[:telefone] == telefone && c[:id] != id }
  end

  def nome_duplicado?(nome, id = nil)
    @contatos.any? { |c| c[:nome].downcase == nome.downcase && c[:id] != id }
  end
end