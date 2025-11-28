# Calculadora em Ruby

puts "=== CALCULADORA ==="
puts ""

# Solicita o primeiro número
print "Digite o primeiro número: "
numero1 = gets.chomp.to_f #

# Solicita o segundo número
print "Digite o segundo número: "
numero2 = gets.chomp.to_f

# Exibe as operações disponíveis
puts ""
puts "Escolha a operação:"
puts "1 - Adição (+)"
puts "2 - Subtração (-)"
puts "3 - Multiplicação (*)"
puts "4 - Divisão (/)"
print "Digite o número da operação: "
operacao = gets.chomp.to_i

# Realiza a operação escolhida
puts ""
case operacao
when 1
  resultado = numero1 + numero2
  puts "Resultado: #{numero1} + #{numero2} = #{resultado}"
when 2
  resultado = numero1 - numero2
  puts "Resultado: #{numero1} - #{numero2} = #{resultado}"
when 3
  resultado = numero1 * numero2
  puts "Resultado: #{numero1} * #{numero2} = #{resultado}"
when 4
  if numero2 == 0
    puts "Erro: Não é possível dividir por zero!"
  else
    resultado = numero1 / numero2
    puts "Resultado: #{numero1} / #{numero2} = #{resultado}"
  end
else
  puts "Operação inválida!"
end
