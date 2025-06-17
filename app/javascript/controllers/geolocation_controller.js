import { Controller } from "@hotwired/stimulus"

const options = {
  enableHighAccuracy: true,
  timeout: 5000,
  maximumAge: 0,
};

// Connects to data-controller="geolocation"
export default class extends Controller {
  static targets = ["city", "loading"];

  async search() {
    try {
      this.showLoading(true);
      const position = await this.getPosition();
      const city = await this.getCityName(position.coords);
      const province = await this.getProvinceName(position.coords);
      
      window.location.href = `/weather_locations?city=${encodeURIComponent(city)}&province=${encodeURIComponent(province)}`;
    } catch (error) {
      this.cityTarget.textContent = "Error obteniendo ubicación";
      console.error(error);
    } finally {
      this.showLoading(false);
    }
  }

  getPosition() {
    return new Promise((resolve, reject) => {
      navigator.geolocation.getCurrentPosition(resolve, reject, options);
    });
  }

  async getCityName(coords) {
    const response = await fetch(
      `https://nominatim.openstreetmap.org/reverse?format=json&lat=${coords.latitude}&lon=${coords.longitude}`
    );
    const data = await response.json();
    return this.extractCityName(data.address);
  }

  async getProvinceName(coords) {
    const response = await fetch(
      `https://nominatim.openstreetmap.org/reverse?format=json&lat=${coords.latitude}&lon=${coords.longitude}`
    );
    const data = await response.json();
    return this.extractProvinceName(data.address);
  }

  extractCityName(address) {
    return address.city || 
           address.town || 
           address.village || 
           address.municipality || 
           "Ubicación no identificada";
  }

  extractProvinceName(address) {
    return address.province || 
           "Ubicación no identificada";
  }

  showLoading(show) {
    if (this.hasLoadingTarget) {
      this.loadingTarget.style.display = show ? "inline-block" : "none";
    }
  }
}
