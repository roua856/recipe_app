class AddCategoryIdToRecipes < ActiveRecord::Migration[8.0]
  def change
    add_column :recipes, :category_id, :integer
    add_index :recipes, :category_id
  end
end
