class CreateWorks < ActiveRecord::Migration[8.1]
  def change
    create_table :works do |t|
      t.string :mountain
      t.float :distance
      t.integer :time_min
      t.float :pace
      t.string :date

      t.timestamps
    end
  end
end
