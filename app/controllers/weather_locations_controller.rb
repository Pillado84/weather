class WeatherLocationsController < ApplicationController
    def index
        @city = params[:city]
        @province = params[:province]

        aemet_service = AemetService.new(@province, @city)
        @weather_data = aemet_service.get_weather_data
        @origen = @weather_data['origen']
        @resultado = get_temperature(@weather_data, @city)
    end

    private
    
    # Recupera la información de temperatura para una ciudad dada a partir de los datos JSON proporcionados.
    #
    # @param data_json [Hash] Los datos JSON que contienen la información de temperatura de ciudades y provincias.
    # @param city [String] El nombre de la ciudad a buscar.
    # @return [Hash] Si se encuentra la ciudad, devuelve un hash con :max, :min y :font (establecido en "ciudad").
    #   Si no se encuentra, intenta buscar la capital provincial y devuelve sus temperaturas con :font establecido en "provincia".
    #   Si no se encuentra ninguna, devuelve un hash con las claves :error y :details describiendo el problema.
    def get_temperature(data_json, city)

        normalized_city = city.downcase.strip
        
        city_found = data_json["ciudades"].find do |city|
            city["name"].downcase.strip == normalized_city
        end

        if city_found
            return {
                max: city_found["temperatures"]["max"],
                min: city_found["temperatures"]["min"],
                font: "ciudad"
            }
        else
            capital_province = data_json["provincia"]["CAPITAL_PROVINCIA"].downcase.strip
            capital = data_json["ciudades"].find do |ciudad|
                ciudad["name"].downcase.strip == capital_province
            end

            if capital
                return {
                    max: capital["temperatures"]["max"],
                    min: capital["temperatures"]["min"],
                    font: "provincia"
                }
            else
                return {
                    error: "No se encontraron datos de temperatura",
                    details: "La ciudad solicitada y la capital provincial no están en el listado"
                }
            end
        end
    end
end