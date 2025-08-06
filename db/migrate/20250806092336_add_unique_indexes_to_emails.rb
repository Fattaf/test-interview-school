class AddUniqueIndexesToEmails < ActiveRecord::Migration[7.1]
  def change
    add_index :teachers, :email, unique: true
    add_index :students, :email, unique: true
  end
end
