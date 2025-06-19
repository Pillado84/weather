class AemetService
  include HTTParty

  def initialize(province, city)
    @province = province
    @city = city
  end

  def get_weather_data
    code_province = get_code_province
    cod_geo = get_cod_geo

    if code_province == true
      data = { error: "No se encontró la provincia especificada" }
    elsif cod_geo == true
      url = "#{base_uri}/provincias/#{code_province}"
      data = get_weather(url)
    else
      url = "#{base_uri}/provincias/#{code_province}/municipios/#{cod_geo}"
      data = get_weather(url)
    end
    data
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

    error ? error : cod_province
  end

  def get_cod_geo
    code_province = get_code_province
    error = nil
    municipality = nil

    if code_province
      error = true
    else
      url = "#{base_uri}/provincias/#{code_province}/municipios"
      begin
        response = HTTParty.get(url)
        if response.success?
          data = response.parsed_response
          municipality = data["municipios"].find { |m| m["NOMBRE_CAPITAL"].casecmp?(@city) }
          municipality = municipality ? municipality["COD_GEO"] : nil
        end
      rescue
        error = true
      end
    end

    error ? error : municipality
  end

  def get_weather(url)
    response = HTTParty.get(url)
    if response.success?
      data = response.parsed_response
      unless data.present?
        data = { error: "No se encontraron datos del clima" }
      end
    end
    data
  end
end