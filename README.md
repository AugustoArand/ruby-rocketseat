# 🚀 Projetos Ruby - Rocketseat

Este repositório contém uma coleção de projetos desenvolvidos em Ruby para aprendizado e prática dos conceitos fundamentais da linguagem.

## 📁 Projetos

### 1. 📋 Agenda de Contatos
**Localização:** `agenda_contatos/agenda_contatos.rb`

Sistema completo de gerenciamento de contatos com interface de menu interativo.

**Funcionalidades:**
- Adicionar novos contatos (nome e telefone)
- Listar todos os contatos cadastrados
- Buscar contatos por nome
- Remover contatos existentes
- Menu interativo com navegação

**Execução:**
```bash
ruby agenda_contatos/agenda_contatos.rb
```

---

### 2. 🔢 Calculadora
**Localização:** `calculadora/calculadora.rb`

Calculadora simples que realiza operações matemáticas básicas.

**Funcionalidades:**
- Adição
- Subtração
- Multiplicação
- Divisão (com proteção contra divisão por zero)

**Execução:**
```bash
ruby calculadora/calculadora.rb
```

---

### 3. 🎲 Jogo de Adivinhação
**Localização:** `guess_number/jogo_adivinhacao.rb`

Jogo interativo onde o jogador tenta adivinhar um número secreto.

**Funcionalidades:**
- Número aleatório entre 1 e 100
- Sistema de dicas (maior/menor)
- Limite de 7 tentativas
- Contador de tentativas
- Feedback visual com emojis

**Execução:**
```bash
ruby guess_number/jogo_adivinhacao.rb
```

---

### 4. 🎂 Calculadora de Idade
**Localização:** `calculadora_idade/calculadora_idade.rb`

Uma ferramenta que pergunta a data de nascimento do usuário e calcula a idade exata em anos.

**Funcionalidades:**
- Solicita data de nascimento no formato "dd/mm/aaaa"
- Validação de formato com Regex
- Manipulação de datas usando a classe `Date`
- Tratamento de erros para datas inválidas (ex: 31/02/2000)
- Cálculo preciso considerando se o aniversário já ocorreu no ano
- Validação para evitar datas no futuro

**Conceitos Praticados:**
- Fundamentos: Entrada e saída
- Tipos de Dados: Datas, Strings, Regex, Conversões
- Estruturas de Controle: `begin/rescue` para tratamento de exceções

**Execução:**
```bash
ruby calculadora_idade/calculadora_idade.rb
```

---

## 🎓 Conceitos de Ruby Utilizados

### 1. **Classes e Programação Orientada a Objetos**
```ruby
class AgendaContatos
  def initialize
    @contatos = []
  end
end
```
- Definição de classes com `class`
- Método construtor `initialize`
- Variáveis de instância com `@`

### 2. **Arrays e Hashes**
```ruby
@contatos << { nome: nome, telefone: telefone }
```
- Arrays dinâmicos
- Hashes (símbolos como chaves)
- Operador `<<` para adicionar elementos

### 3. **Entrada e Saída (I/O)**
```ruby
print "Digite seu nome: "
nome = gets.chomp
puts "Olá, #{nome}!"
```
- `gets.chomp` para capturar entrada do usuário
- `puts` e `print` para saída de dados

### 4. **Estruturas de Controle**

**Loops:**
```ruby
loop do
  # código
  break if condicao
end
```

**Condicionais:**
```ruby
case opcao
when 1
  adicionar_contato
when 2
  listar_contatos
else
  puts "Opção inválida"
end
```

### 5. **Conversão de Tipos**
```ruby
numero = gets.chomp.to_i   # String para Integer
valor = gets.chomp.to_f     # String para Float
```

### 6. **Métodos e Iteradores**
```ruby
@contatos.each_with_index do |contato, index|
  puts "#{index + 1}. #{contato[:nome]}"
end

resultados = @contatos.select { |contato| contato[:nome].include?(termo) }
```
- `each_with_index` para iterar com índice
- `select` para filtrar elementos
- Blocos de código com `do...end` e `{ }`

### 7. **Interpolação de Strings**
```ruby
puts "Olá, #{nome}! Você tem #{idade} anos."
```
- Uso de `#{}` para interpolar variáveis em strings

### 8. **Números Aleatórios**
```ruby
numero_secreto = rand(MIN..MAX)
```
- Método `rand` para gerar números aleatórios
- Ranges com `..`

### 9. **Manipulação de Datas**
```ruby
require 'date'

data_nascimento = Date.new(ano, mes, dia)
data_atual = Date.today
idade = data_atual.year - data_nascimento.year
```
- Biblioteca `Date` para trabalhar com datas
- Criação de objetos de data
- Comparação e cálculos com datas

### 10. **Regex (Expressões Regulares)**
```ruby
data_str.match?(/^\d{2}\/\d{2}\/\d{4}$/)
```
- Validação de formato usando expressões regulares
- Método `match?` para verificar padrões

### 11. **Métodos de String**
```ruby
nome.downcase    # Converte para minúsculas
nome.empty?      # Verifica se está vazio
nome.include?()  # Verifica se contém substring
nome.split('/')  # Divide string em array
```

### 12. **Validações e Tratamento de Erros**
```ruby
if numero2 == 0
  puts "Erro: Não é possível dividir por zero!"
else
  resultado = numero1 / numero2
end

begin
  data_nascimento = Date.new(ano, mes, dia)
rescue Date::Error, ArgumentError
  puts "❌ Erro: Data inválida!"
end
```
- Estrutura `begin/rescue` para capturar exceções
- Tratamento de erros específicos (`Date::Error`, `ArgumentError`)

### 13. **Símbolos**
```ruby
{ nome: "João", telefone: "123456" }
# Equivalente a: { :nome => "João", :telefone => "123456" }
```
- Uso de símbolos (`:nome`) como chaves de hash

### 14. **Constantes**
```ruby
MIN = 1
MAX = 100
```
- Declaração de constantes com letras maiúsculas

---

## 🚀 Como Executar

### Pré-requisitos
- Ruby instalado (versão 2.5 ou superior)

### Verificar instalação do Ruby:
```bash
ruby --version
```

### Executar qualquer projeto:
```bash
ruby caminho/do/arquivo.rb
```

---

## 📚 Recursos de Aprendizado

- [Documentação Oficial do Ruby](https://www.ruby-lang.org/pt/)
- [Ruby Style Guide](https://rubystyle.guide/)
- [Rocketseat](https://www.rocketseat.com.br/)

---

## 🤝 Contribuições

Este é um projeto de aprendizado. Sugestões e melhorias são bem-vindas!

---

**Desenvolvido com 💜 durante os estudos na Rocketseat**
