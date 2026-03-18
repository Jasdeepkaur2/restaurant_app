class RestaurantsController < ApplicationController
  def index
    if params[:search].present?
      @restaurants = Restaurant
        .where("name LIKE ?", "%#{params[:search]}%")
        .page(params[:page])
        .per(10)
    else
      @restaurants = Restaurant.page(params[:page]).per(10)
    end
  end

  def show
    @restaurant = Restaurant.find(params[:id])
  end
end
