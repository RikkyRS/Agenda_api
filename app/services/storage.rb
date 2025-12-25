require 'json'

class Storage
  ARQUIVO = 'contatos.json'

  def self.carregar
    return [] unless File.exist?(ARQUIVO)

    file = File.read(ARQUIVO)
    JSON.parse(file, symbolize_names: true)
  rescue JSON::ParserError
    []
  end

  def self.salvar(contatos)
    File.write(ARQUIVO, JSON.pretty_generate(contatos))
  end
end