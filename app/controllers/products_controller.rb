require 'ostruct'

class ProductsController < ApplicationController
  def index
    response = HTTParty.get("http://localhost:8080/products")
    @products = JSON.parse(response.body)
  end

  def new
    response = HTTParty.get("http://localhost:8080/categories")
    @categories = JSON.parse(response.body).map { |cat| OpenStruct.new(cat) }
   
  end

  def create
    details = []
    if params[:detailName].present? && params[:detailValue].present?
      params[:detailName].each_with_index do |name, index|
        if name.present? && params[:detailValue][index].present?
          details << { name: name, value: params[:detailValue][index] }
        end
      end
    end

    product = {
      name: params[:name],
      price: params[:price],
      category: { id: params[:category_id].to_i },
      details: details
    }
    HTTParty.post("http://localhost:8080/products", body: product.to_json, headers: { 'Content-Type' => 'application/json' })
    redirect_to products_path
  end
  def edit
    response = HTTParty.get("http://localhost:8080/products/#{params[:id]}")
    product_data = JSON.parse(response.body)
    @product = OpenStruct.new(product_data)
    response_categories = HTTParty.get("http://localhost:8080/categories")
    @categories = JSON.parse(response_categories.body).map { |cat| OpenStruct.new(cat) }
  end

  def update
    details = []
    if params[:detailName].present? && params[:detailValue].present?
      params[:detailName].each_with_index do |name, index|
        if name.present? && params[:detailValue][index].present?
          detail = { name: name, value: params[:detailValue][index] }
          detail[:id] = params[:detailID][index].to_i if params[:detailID].present? && params[:detailID][index].present?
          details << detail
        end
      end
    end

    product = {
      name: params[:name],
      price: params[:price],
      category: { id: params[:category].to_i },
      details: details
    }
    HTTParty.put("http://localhost:8080/products/#{params[:id]}", body: product.to_json, headers: { 'Content-Type' => 'application/json' })
    redirect_to products_path
  end
  def destroy
    HTTParty.delete("http://localhost:8080/products/#{params[:id]}")
    redirect_to products_path
  end
end
