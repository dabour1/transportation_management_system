class CreateDrivers < ActiveRecord::Migration[8.0]
  def change
    create_table :drivers do |t|
      t.string :name
      t.string :license_number
      t.string :phone_number 
      t.string :city
      t.string :email 
      t.string :password_digest

      t.timestamps
    end
  end
end
