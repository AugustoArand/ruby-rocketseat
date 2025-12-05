## Conceitos Praticados
# - Fundamentos: Entrada e saída.
# - Tipos de Dados:
#   - Datas: Uso da classe `Date` para manipular as datas.
#   - Strings: Para receber a entrada do usuário.
#   - Regex: Para validar se o formato da data inserida está correto.
#   - Conversões: Transformar a string da data em um objeto `Date`.
# - Estruturas de Controle:
#   - `begin/rescue` para tratar datas inválidas (ex: 31/02/2000).

require 'date'

def calcular_idade(data_nascimento)
  data_atual = Date.today
  idade = data_atual.year - data_nascimento.year
  
  # Ajusta a idade se o aniversário ainda não ocorreu este ano
  if data_atual.month < data_nascimento.month || 
     (data_atual.month == data_nascimento.month && data_atual.day < data_nascimento.day)
    idade -= 1
  end
  
  idade
end

def validar_formato(data_str)
  # Regex para validar formato dd/mm/aaaa
  data_str.match?(/^\d{2}\/\d{2}\/\d{4}$/)
end

puts "=" * 50
puts "CALCULADORA DE IDADE"
puts "=" * 50
puts

loop do
  print "Digite sua data de nascimento (dd/mm/aaaa): "
  data_input = gets.chomp
  
  # Valida o formato da data
  unless validar_formato(data_input)
    puts "❌ Erro: Formato inválido! Use o formato dd/mm/aaaa"
    puts
    next
  end
  
  begin
    # Converte a string para objeto Date
    dia, mes, ano = data_input.split('/').map(&:to_i)
    data_nascimento = Date.new(ano, mes, dia)
    
    # Verifica se a data não é no futuro
    if data_nascimento > Date.today
      puts "❌ Erro: A data de nascimento não pode ser no futuro!"
      puts
      next
    end
    
    # Calcula a idade
    idade = calcular_idade(data_nascimento)
    
    puts
    puts "=" * 50
    puts "✅ Você tem #{idade} anos!"
    puts "=" * 50
    puts
    
    break
    
  rescue Date::Error, ArgumentError
    puts "❌ Erro: Data inválida! Exemplo de data inválida: 31/02/2000"
    puts
  end
end
