class CategoriesController < ApplicationController
  def index
    response = HTTParty.get("http://localhost:8080/categories")
    @categories = JSON.parse(response.body)
  end
  def new
  
  end

  def create
    category = {
      name: params[:name]
    }
    HTTParty.post("http://localhost:8080/categories", body: category.to_json, headers: { 'Content-Type' => 'application/json' })
    redirect_to categories_path
  end
end
