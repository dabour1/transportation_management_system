class CreateTrucks < ActiveRecord::Migration[8.0]
  def change
    create_table :trucks do |t|
      t.string :name
      t.string :truck_type
      t.string :remote_id

      t.timestamps
    end
  end
end
