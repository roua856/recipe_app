class CommentsController < ApplicationController
  before_action :authenticate_user!  # so only logged-in users can delete
  before_action :set_recipe
  before_action :set_comment, only: [ :destroy ]

  def create
    @comment = @recipe.comments.build(comment_params)
    @comment.user = current_user
    if @comment.save
      redirect_to @recipe, notice: "Comment added!"
    else
      redirect_to @recipe, alert: "Could not add comment."
    end
  end

  def destroy
    if current_user.admin? || @comment.user == current_user
      @comment.destroy
      redirect_to @recipe, notice: "Comment deleted!"
    else
      redirect_to @recipe, alert: "You are not authorized to delete this comment."
    end
  end
  def edit
      @recipe = Recipe.find(params[:recipe_id])
      @comment = @recipe.comments.find(params[:id])
  end


  def update
    @recipe = Recipe.find(params[:recipe_id])
    @comment = @recipe.comments.find(params[:id])

    if @comment.update(comment_params)
      redirect_to recipe_path(@recipe), notice: "Comment updated!"
    else
      render :edit
    end
 end


  private

  def set_recipe
    @recipe = Recipe.find(params[:recipe_id])
  end

  def set_comment
    @comment = @recipe.comments.find(params[:id])
  end

  def comment_params
   params.require(:comment).permit(:content, :rating)
  end
end
