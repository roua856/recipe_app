class CreateRecipes < ActiveRecord::Migration[8.0]
  def change
    create_table :recipes do |t|
      t.string :title
      t.text :description
      t.text :ingredients
      t.text :steps
      t.string :category
      t.references :user, null: false, foreign_key: true
      t.string :image

      t.timestamps
    end
  end
end
