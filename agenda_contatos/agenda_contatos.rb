# Agenda de Contatos - Sistema de Gerenciamento
# Permite adicionar, listar, buscar e remover contatos

class AgendaContatos
  def initialize
    @contatos = []
  end

  def adicionar_contato
    puts "\n--- Adicionar Novo Contato ---"
    print "Nome: "
    nome = gets.chomp
    
    if nome.empty?
      puts "Nome não pode estar vazio!"
      return
    end
    
    print "Telefone: "
    telefone = gets.chomp
    
    if telefone.empty?
      puts "Telefone não pode estar vazio!"
      return
    end
    
    @contatos << { nome: nome, telefone: telefone }
    puts "\n✓ Contato '#{nome}' adicionado com sucesso!"
  end

  def listar_contatos
    puts "\n--- Lista de Contatos ---"
    
    if @contatos.empty?
      puts "Nenhum contato cadastrado."
      return
    end
    
    @contatos.each_with_index do |contato, index|
      puts "#{index + 1}. Nome: #{contato[:nome]} | Telefone: #{contato[:telefone]}"
    end
    puts "\nTotal de contatos: #{@contatos.length}"
  end

  def buscar_contato
    puts "\n--- Buscar Contato ---"
    print "Digite o nome para buscar: "
    nome_busca = gets.chomp.downcase
    
    resultados = @contatos.select { |contato| contato[:nome].downcase.include?(nome_busca) }
    
    if resultados.empty?
      puts "Nenhum contato encontrado com '#{nome_busca}'."
    else
      puts "\nContatos encontrados:"
      resultados.each do |contato|
        puts "  → Nome: #{contato[:nome]} | Telefone: #{contato[:telefone]}"
      end
    end
  end

  def remover_contato
    puts "\n--- Remover Contato ---"
    
    if @contatos.empty?
      puts "Nenhum contato cadastrado para remover."
      return
    end
    
    listar_contatos
    print "\nDigite o número do contato a remover: "
    indice = gets.chomp.to_i - 1
    
    if indice >= 0 && indice < @contatos.length
      contato_removido = @contatos.delete_at(indice)
      puts "\n✓ Contato '#{contato_removido[:nome]}' removido com sucesso!"
    else
      puts "Número inválido!"
    end
  end

  def menu
    loop do
      puts "\n================================"
      puts "     AGENDA DE CONTATOS"
      puts "================================"
      puts "1. Adicionar contato"
      puts "2. Listar contatos"
      puts "3. Buscar contato"
      puts "4. Remover contato"
      puts "5. Sair"
      puts "================================"
      print "Escolha uma opção: "
      
      opcao = gets.chomp.to_i
      
      case opcao
      when 1
        adicionar_contato
      when 2
        listar_contatos
      when 3
        buscar_contato
      when 4
        remover_contato
      when 5
        puts "\nEncerrando agenda... Até logo!"
        break
      else
        puts "\nOpção inválida! Tente novamente."
      end
    end
  end
end

# Executar o programa
agenda = AgendaContatos.new
agenda.menu
