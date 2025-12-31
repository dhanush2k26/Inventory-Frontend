class HomeController < ApplicationController
  def index
    # Fetch counts from the backend
    begin
      products_response = HTTParty.get("http://localhost:8080/products")
      @products_count = JSON.parse(products_response.body).length
    rescue
      @products_count = 0
    end

    begin
      categories_response = HTTParty.get("http://localhost:8080/categories")
      @categories_count = JSON.parse(categories_response.body).length
    rescue
      @categories_count = 0
    end

    begin
      brands_response = HTTParty.get("http://localhost:8080/brands")
      @brands_count = JSON.parse(brands_response.body).length
    rescue
      @brands_count = 0
    end
  end
end
