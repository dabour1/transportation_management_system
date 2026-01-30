# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.0].define(version: 2024_12_27_183845) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "drivers", force: :cascade do |t|
    t.string "name"
    t.string "license_number"
    t.string "phone_number"
    t.string "city"
    t.string "email"
    t.string "password_digest"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "truck_assignments", force: :cascade do |t|
    t.bigint "driver_id", null: false
    t.bigint "truck_id", null: false
    t.date "assignment_date"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["driver_id"], name: "index_truck_assignments_on_driver_id"
    t.index ["truck_id"], name: "index_truck_assignments_on_truck_id"
  end

  create_table "trucks", force: :cascade do |t|
    t.string "name"
    t.string "truck_type"
    t.string "remote_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "truck_assignments", "drivers"
  add_foreign_key "truck_assignments", "trucks"
end
