# app/db/migrate/[timestamp]_remove_category_from_recipes.rb
class RemoveCategoryFromRecipes < ActiveRecord::Migration[6.0]
  def change
    remove_column :recipes, :category, :string
  end
end
