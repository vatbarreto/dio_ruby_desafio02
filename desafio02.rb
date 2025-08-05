loop do
    system 'clear'

    puts '# Menu de Operações #'
    puts '1 - Soma'
    puts '2 - Subtração'
    puts '3 - Multiplicação'
    puts '4 - Divisão'
    puts '0 - SAIR'
    puts
    print '# Selecione uma opção: '
    opcao = gets.chomp.to_i
    puts

    if opcao == 0
        puts '# FIM DA EXECUÇÃO!'
        break
    elsif opcao in 1..4
        print "# Digite um número: "
        n1 = gets.chomp.to_f
        print "# Digite outro número: "
        n2 = gets.chomp.to_f
        puts
        case opcao
        when 1
            puts "# #{n1} + #{n2} = %.4f" % (n1 + n2)
        when 2
            puts "# #{n1} - #{n2} = %.4f" % (n1 - n2)
        when 3
            puts "# #{n1} * #{n2} = %.4f" % (n1 * n2)
        when 4
            if n2 == 0
                puts "# Impossível dividir por 0."
            else
                puts "# #{n1} / #{n2} = %.4f" % (n1 / n2)
            end
        end
    else
        puts '# Opção inválida!'
    end
    puts
    print "# Pressione uma tecla para retornar ao Menu de Operações."
    gets.chomp
end
