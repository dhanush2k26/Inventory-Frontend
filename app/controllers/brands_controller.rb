require 'ostruct'

class BrandsController < ApplicationController
  def index
    response = HTTParty.get("http://localhost:8080/brands")
    @brands = JSON.parse(response.body)
  end

  def new
    response_categories = HTTParty.get("http://localhost:8080/categories")
    @categories = JSON.parse(response_categories.body).map { |cat| OpenStruct.new(cat) }
  end

  def create
    categories = []
    if params[:categories].present?
      params[:categories].each do |cat_id|
        categories << { id: cat_id.to_i } if cat_id.present?
      end
    end

    brand = {
      name: params[:name],
      categories: categories
    }
    HTTParty.post("http://localhost:8080/brands", body: brand.to_json, headers: { 'Content-Type' => 'application/json' })
    redirect_to brands_path
  end

  def edit
    response = HTTParty.get("http://localhost:8080/brands/#{params[:id]}")
    @brand = JSON.parse(response.body)
    response_categories = HTTParty.get("http://localhost:8080/categories")
    @categories = JSON.parse(response_categories.body).map { |cat| OpenStruct.new(cat) }
  end

  def update
    categories = []
    if params[:categories].present?
      params[:categories].each do |cat_id|
        categories << { id: cat_id.to_i } if cat_id.present?
      end
    end

    brand = {
      name: params[:name],
      categories: categories
    }
    HTTParty.put("http://localhost:8080/brands/#{params[:id]}", body: brand.to_json, headers: { 'Content-Type' => 'application/json' })
    redirect_to brands_path
  end

  def destroy
    HTTParty.delete("http://localhost:8080/brands/#{params[:id]}")
    redirect_to brands_path
  end
end