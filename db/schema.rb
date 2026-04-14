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

ActiveRecord::Schema[8.1].define(version: 2026_04_13_225109) do
  create_table "actualites", force: :cascade do |t|
    t.text "contenu"
    t.datetime "created_at", null: false
    t.date "date_publication"
    t.boolean "publie"
    t.string "titre"
    t.datetime "updated_at", null: false
  end

  create_table "admins", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email"
    t.string "password_digest"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_admins_on_email", unique: true
  end

  create_table "membres", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email"
    t.string "nom"
    t.string "prenom"
    t.string "role"
    t.integer "section_id", null: false
    t.datetime "updated_at", null: false
    t.index ["section_id"], name: "index_membres_on_section_id"
  end

  create_table "sections", force: :cascade do |t|
    t.boolean "active"
    t.datetime "created_at", null: false
    t.text "description"
    t.string "email"
    t.string "nom"
    t.integer "numero"
    t.string "siege"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "membres", "sections"
end
