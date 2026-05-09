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

ActiveRecord::Schema[8.0].define(version: 2026_05_09_005136) do
  create_table "apis", force: :cascade do |t|
    t.string "name"
    t.string "link"
    t.string "description"
    t.integer "automationpage_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "automationpages", force: :cascade do |t|
    t.string "name"
    t.string "link"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "countries", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "llmpages", force: :cascade do |t|
    t.string "name"
    t.string "link"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "llms", force: :cascade do |t|
    t.string "name"
    t.string "link"
    t.integer "llmpage_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "mytypes", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "stories", force: :cascade do |t|
    t.string "name"
    t.integer "mytype_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "description"
    t.string "content"
  end

  create_table "storyhaspeople", force: :cascade do |t|
    t.integer "story_id"
    t.integer "storyperson_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "storypeople", force: :cascade do |t|
    t.string "name"
    t.integer "user_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "uncanny_valley_bodies", force: :cascade do |t|
    t.text "corps_simule"
    t.text "rate"
    t.text "revendication"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "uncanny_valley_roles", force: :cascade do |t|
    t.text "role_sur_scene"
    t.text "action_physique"
    t.text "intention_utilisateur"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "country_id"
    t.string "phone"
    t.string "name"
    t.string "instrumentmusique"
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end
end
