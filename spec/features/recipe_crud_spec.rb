require 'rails_helper'

RSpec.feature "Recipe CRUD", type: :feature do
  scenario "User creates recipe" do
    user = User.create(email: "test@test.com", password: "password")
    login_as(user, scope: :user)

    visit new_recipe_path
    fill_in "Title", with: "My Cake"
    fill_in "Description", with: "Yummy"
    fill_in "Ingredients", with: "Eggs, Flour"
    fill_in "Steps", with: "Mix and bake"
    fill_in "Category", with: "Dessert"
    click_button "Create Recipe"

    expect(page).to have_text("Recipe created!")
    expect(page).to have_text("My Cake")
  end
end
