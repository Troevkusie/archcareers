class AddNameToEmployers < ActiveRecord::Migration[8.1]
  def change
    add_column :employers, :name, :string
  end
end
