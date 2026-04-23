class FavoritesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_favorite, only: [ :destroy ]
 def index
   @favorites = current_user.favorites.includes(:recipe)
 end



  def create
    @recipe = Recipe.find(params[:recipe_id])
    current_user.favorites.create(recipe: @recipe)
    redirect_to @recipe, notice: "Added to favorites 💜"
 end


  def destroy
    @favorite.destroy
    redirect_to favorites_path, notice: "Removed from favorites"
  end

  private

  def set_favorite
    @favorite = current_user.favorites.find(params[:id])
  end
end
