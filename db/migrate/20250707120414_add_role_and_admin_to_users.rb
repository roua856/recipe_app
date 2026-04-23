class AddRoleAndAdminToUsers < ActiveRecord::Migration[8.0]
  def change
    unless column_exists?(:users, :role)
      add_column :users, :role, :string, default: "user"
    end

    unless column_exists?(:users, :admin)
      add_column :users, :admin, :boolean, default: false
    end
  end
end
