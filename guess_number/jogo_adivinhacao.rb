# Jogo de Adivinhação
# O programa escolhe um número aleatório e o jogador tenta adivinhar

puts "=" * 50
puts "Bem-vindo ao Jogo de Adivinhação!"
puts "=" * 50

# Definir o intervalo do jogo
MIN = 1
MAX = 100

# Programa escolhe um número aleatório
numero_secreto = rand(MIN..MAX)

# Contador de tentativas
tentativas = 0
max_tentativas = 7

puts "\nEu pensei em um número entre #{MIN} e #{MAX}."
puts "Você tem #{max_tentativas} tentativas para adivinhar!"
puts "\n"

# Loop do jogo
loop do
  print "Digite seu palpite: "
  palpite = gets.chomp.to_i
  
  tentativas += 1
  tentativas_restantes = max_tentativas - tentativas
  
  if palpite == numero_secreto
    puts "\n🎉 Parabéns! Você acertou!"
    puts "O número era #{numero_secreto}."
    puts "Você precisou de #{tentativas} tentativa(s)."
    break
  elsif tentativas >= max_tentativas
    puts "\n😞 Game Over! Suas tentativas acabaram."
    puts "O número secreto era #{numero_secreto}."
    break
  elsif palpite < numero_secreto
    puts "❌ Errado! O número é MAIOR que #{palpite}."
    puts "Tentativas restantes: #{tentativas_restantes}\n\n"
  else
    puts "❌ Errado! O número é MENOR que #{palpite}."
    puts "Tentativas restantes: #{tentativas_restantes}\n\n"
  end
end

puts "\n" + "=" * 50
puts "Obrigado por jogar!"
puts "=" * 50
