class AemetService
  include HTTParty

  def initialize(province, city)
    @province = province
    @city = city
  end

  def get_weather_data
    code_province = get_code_province
    cod_geo = get_cod_geo

    if code_province || cod_geo["error"].present?
      return "No se encontró el código de la provincia o municipio"
    else
        url = "#{base_uri}/provincias/#{code_province}/municipios/#{cod_geo}"
        response = HTTParty.get(url)
        if response.success?
          data = response.parsed_response
          unless data.present?
            return { error: "No se encontraron datos del clima" }
          end
          # Procesar los datos del clima
        else
          nil
        end
    end
  end

  private
  def base_uri
    'https://www.el-tiempo.net/api/json/v2'
  end

  def translate_provinces(province)
    translations = {
      "La Coruña" => "A Coruña",
      # Agrega más traducciones según sea necesario
    }
    translations[province] || province
  end

  def get_code_province
    url = "#{base_uri}/provincias"
    cod_province = nil
    error = false
    begin
        response = HTTParty.get(url)
        if response.success?
          data = response.parsed_response
          province = data["provincias"].find { |p| p["NOMBRE_PROVINCIA"].casecmp?(translate_provinces(@province)) }
          cod_province = province ? province["CODPROV"] : nil
        end
    rescue
        error = true
    end

    if error
      error
    else
      cod_province
    end
  end

  def get_cod_geo
    code_province = get_code_province
    error = nil
    municipality = nil

    if code_province["error"].present?
        error = "No se encontró el código de la provincia"
    else
        url = "#{base_uri}/provincias/#{code_province}/municipios"
        response = HTTParty.get(url)
        if response.success?
          data = response.parsed_response
          municipality = data["municipios"].find { |m| m["NOMBRE_CAPITAL"].casecmp?(@city) }
          municipality = municipality ? municipality["COD_GEO"] : nil
        end
    end

    if error.nil?
      municipality
    else
      { error: error }
    end
  end
end