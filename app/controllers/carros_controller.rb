class CarrosController < ApplicationController
  def index
    @carros = Carro.all
  end

  def show
    carro_id = params[:id]
    @carro = Carro.find(carro_id)
  end

  def editar
    carro_id = params[:id]
    @carro = Carro.find(carro_id)
  end

  def novo
  end

  def criar
    if params[:nome].blank?
      flash[:error] = "O nome do carro não pode ser vazio"
      return redirect_to "/carros/novo"
    end

    Carro.create(params.permit(:nome, :modelo, :ano))

    flash[:success] = "Carro criado com sucesso"

    redirect_to carros_path
  end

  def alterar
    if params[:id].blank?
      flash[:error] = "O ID do carro não pode ser vazio"
      return redirect_to "/carros"
    end

    if params[:nome].blank?
      flash[:error] = "O nome do carro não pode ser vazio"
      return redirect_to "/carros/#{params[:id]}/editar"
    end

    carro_id = params[:id]
    carro = Carro.find(carro_id)

    carro.nome = params[:nome]
    carro.modelo = params[:modelo]
    carro.ano = params[:ano]
    carro.save

    flash[:success] = "Carro atualizado com sucesso"

    redirect_to carros_path
  end

  def apagar
    carro_id = params[:id]
    carro = Carro.find(carro_id)
    carro.destroy

    flash[:success] = "Carro apagado com sucesso"

    redirect_to carros_path
  end
end
