dessert = Category.find_or_create_by(name: "Dessert")
main = Category.find_or_create_by(name: "Main Dish")

Recipe.create(
  title: "Tarte aux pommes",
  category_id: dessert.id,
  user_id: 1
)

Recipe.create(
  title: "Poulet rôti",
  category_id: main.id,
  user_id: 1
)
