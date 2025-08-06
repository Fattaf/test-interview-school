class CreateClassrooms < ActiveRecord::Migration[7.1]
  def change
    create_table :classrooms do |t|
      t.string :name, null: false
      t.string :building

      t.timestamps
    end
  end
end
