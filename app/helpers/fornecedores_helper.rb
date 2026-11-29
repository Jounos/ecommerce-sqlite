module FornecedoresHelper
  def formata_hora(data)
    data.strftime("%d/%m/%y %H:%m")
  end
end
