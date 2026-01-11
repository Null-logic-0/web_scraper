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

ActiveRecord::Schema[8.1].define(version: 2026_01_11_094108) do
  create_table "pages", force: :cascade do |t|
    t.string "check_type"
    t.datetime "created_at", null: false
    t.string "match_text"
    t.string "name"
    t.string "selector"
    t.datetime "updated_at", null: false
    t.string "url"
  end

  create_table "results", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "page_id", null: false
    t.boolean "success"
    t.datetime "updated_at", null: false
    t.index ["page_id"], name: "index_results_on_page_id"
  end

  create_table "scrapers", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "results", "pages"
end
