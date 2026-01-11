class AddNameToPages < ActiveRecord::Migration[8.1]
  def change
    add_column :pages, :name, :string
  end
end
