class WeatherLocationsController < ApplicationController
    def index
        @city = params[:city]
        @province = params[:province]
        aemet_service = AemetService.new(@province, @city)
        @weather_data = aemet_service.get_weather_data
    end
end