class AddTypeToWorks < ActiveRecord::Migration[8.1]
  def change
    add_column :works, :work_type, :string
  end
end
