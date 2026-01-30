class CreateTruckAssignments < ActiveRecord::Migration[8.0]
  def change
    create_table :truck_assignments do |t|
      t.references :driver, null: false, foreign_key: true
      t.references :truck, null: false, foreign_key: true
      t.date :assignment_date

      t.timestamps
    end
  end
end
