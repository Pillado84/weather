# Weather Checker - Consulta el tiempo en tu zona ☀️🌧️

Aplicación web desarrollada en Ruby 3.3.8 y Rails 8.0.2 para consultar el pronóstico meteorológico en tu ubicación actual o en cualquier ciudad de España.

## Características principales
- Detección automática de tu ubicación mediante geolocalización y Nominatim (OpenStreetMap)
- Consulta del tiempo actual y pronóstico usando la API pública de AEMET ([el-tiempo.net/api](https://www.el-tiempo.net/api))[1]
- Interfaz sencilla y responsive
- Uso de componentes reutilizables con ViewComponent
- Integración HTTP sencilla con HTTParty

## Gemas utilizadas
- `view_component` — para construir componentes de interfaz reutilizables
- `httparty` — para consumir APIs externas

## APIs utilizadas
- **AEMET (el-tiempo.net/api, versión 2):**  
  Proporciona datos meteorológicos de toda España en formato JSON, sin necesidad de registro ni autenticación[1].  
  Ejemplo de endpoints:
  - Listado de provincias: `https://www.el-tiempo.net/api/json/v2/provincias`
  - Municipios de una provincia: `https://www.el-tiempo.net/api/json/v2/provincias/[CODPROV]/municipios`
  - Tiempo de un municipio: `https://www.el-tiempo.net/api/json/v2/provincias/[CODPROV]/municipios/[ID]`
- **Nominatim (OpenStreetMap):**  
  Se utiliza para la geocodificación inversa: convierte las coordenadas GPS obtenidas del navegador en el nombre de la ciudad o municipio[4][6].

## ¿Cómo funciona?
1. En la página principal, pulsa el botón para localizar tu ubicación.
2. El sistema obtiene tus coordenadas y las convierte en el nombre de tu ciudad usando Nominatim.
3. Se redirige automáticamente al controlador `weather`, que consulta la API de AEMET para mostrar el pronóstico meteorológico de tu zona.

## Instalación y uso

git clone https://github.com/tu-usuario/weather-checker.git
cd weather-checker
bundle install
rails db:setup
rails server

text
Abre [http://localhost:3000](http://localhost:3000) en tu navegador.

## Estructura principal del proyecto

- `app/controllers/home_controller.rb` — Página principal y botón de localización
- `app/controllers/weather_locations_controller.rb` — Lógica para mostrar el tiempo según la ciudad
- `app/services/aemet_service.rb` — Servicio para consumir la API de AEMET
- `app/javascript/controllers/geolocation_controller.js` — Obtención de la ubicación y ciudad del usuario
- Vistas y componentes en `app/views/` y `app/components/`

## Créditos y licencias

- Datos meteorológicos: © AEMET, Gobierno de España[1]
- Geolocalización: © OpenStreetMap contributors, ODbL 1.0[6]

---

¿Quieres añadir ejemplos de uso, capturas de pantalla o instrucciones para despliegue en producción?