require 'httparty'
require 'json'

num_poke = nil

# Este loop es el encargado de validar la entrada
loop do 
  puts "======= POKÉDEX - RUBY ======="
  print "Introducer el número de pokémon que quieres buscar: "
  entrada = gets.chomp

  if entrada.match?(/^\d+$/)
    num_poke = entrada.to_i
    if num_poke > 1025
      puts "[!] Actualmente solo existen 1025 Pokémons, intenta de nuevo."
    else 
      break # <-- Esto hace que se rompa el bucle y permita continuar al flujo del programa
    end
  else 
    puts "Por favor ingresa una entrada válida (sin letras ni espacios)"
  end
end

# ---------
begin
  url = "https://pokeapi.co/api/v2/pokemon/#{num_poke}"
  respuesta = HTTParty.get(url)

  if respuesta.code == 200
    datos = respuesta.parsed_response

    puts "\n#########################"
    puts "#                        #"
    puts "#  Nombre: "
    puts "#   #{datos['name'].capitalize}"
    puts "# Altura: "
    puts "#   #{datos['height']}"
    puts "# Habilidades: "
    datos['abilities'].each do |habilidad|
      puts "#   - #{habilidad['ability']['name'].capitalize}"
    end

    puts "#                      #"
    puts "#########################"

  else
    puts "[!] Por desgracua el pokémon número {#{num_poke}} no existe."
  end

rescue 
  puts "[x] Error de conexión: No se pudo conectar con el servidor."
end







