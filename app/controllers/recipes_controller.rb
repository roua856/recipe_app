class RecipesController < ApplicationController
  before_action :authenticate_user!, except: [ :index, :show ]
  before_action :set_recipe, only: [ :show, :edit, :update, :destroy, :favorite ]
  before_action :authorize_user!, only: [ :edit, :update, :destroy ]
  before_action :require_admin, only: [ :edit, :update, :destroy ]
 before_action :require_admin, if: -> { action_name.in?(%w[manage delete_all]) }

  def index
    if params[:category].present?
      category = Category.find_by(name: params[:category])
      @recipes = category ? category.recipes : Recipe.none
    elsif params[:query].present?
      @recipes = Recipe.where("title ILIKE ?", "%#{params[:query]}%")
    else
      @recipes = Recipe.all
    end
  end




  def show
    @categories = Category.all # 👈 Fix for the sidebar
    @comment = Comment.new
     @recipe = Recipe.find(params[:id])
  end

  def new
    @recipe = current_user.recipes.build
  end
 def create
    @recipe = current_user.recipes.build(recipe_params)
    if @recipe.save
      redirect_to @recipe
    else
      render :new, status: :unprocessable_entity
    end
  end







  def edit
    @categories = Category.all # 👈 Optional: if edit view uses categories
  end

  def update
    if @recipe.update(recipe_params)
      redirect_to @recipe, notice: "Recipe updated!"
    else
      render :edit
    end
  end

  def destroy
    @recipe.destroy
    redirect_to recipes_path, notice: "Recipe deleted successfully."
  end

  def favorite
    # Implement favoriting logic here
  end

  private

  def set_recipe
    @recipe = Recipe.find(params[:id])
  end

  def authorize_user!
    unless current_user.admin? || @recipe.user == current_user
      redirect_to recipes_path, alert: "You are not authorized"
    end
  end

  def recipe_params
   params.require(:recipe).permit(:title, :description, :ingredients, :steps, :image, :category_id)
  end





  def require_admin
    unless current_user&.admin?
      redirect_to root_path, alert: "⛔ You are not authorized to access this section."
    end
 end
end
