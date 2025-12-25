class ContatosController < ApplicationController
  def index
    contatos = Contato.all
    render json: contatos
  end

  def create
    contato = Contato.new(contato_params)

    if contato.save
      render json: contato, status: :created
    else
      render json: { errors: contato.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def contato_params
    params.require(:contato).permit(:nome, :telefone)
  end
end
