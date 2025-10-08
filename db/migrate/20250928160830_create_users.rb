class CreateUsers < ActiveRecord::Migration[7.1]
  def change
    create_table :users do |t|
      t.string :first_name, null: false
      t.string :last_name, null: false
      t.integer :role, null: false, default: 1
      t.string :telegram
      t.decimal :rating, precision: 3, scale: 1
      t.string :university
      t.string :speciality
      t.string :grade

      t.timestamps
    end

    add_index :users, :role
    add_index :users, :telegram, unique: true
  end
end
