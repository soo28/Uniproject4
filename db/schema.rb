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

ActiveRecord::Schema.define(version: 2021_12_01_152233) do

  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "matches", force: :cascade do |t|
    t.bigint "team_a"
    t.bigint "team_b"
    t.datetime "scheduled_on"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.index ["team_a"], name: "index_matches_on_team_a"
    t.index ["team_b"], name: "index_matches_on_team_b"
  end

  create_table "results", force: :cascade do |t|
    t.bigint "match_id", null: false
    t.bigint "team_id", null: false
    t.boolean "won", default: false
    t.boolean "lose", default: false
    t.boolean "draw", default: false
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.index ["draw"], name: "index_results_on_draw"
    t.index ["lose"], name: "index_results_on_lose"
    t.index ["match_id"], name: "index_results_on_match_id"
    t.index ["team_id"], name: "index_results_on_team_id"
    t.index ["won"], name: "index_results_on_won"
  end

  create_table "teams", force: :cascade do |t|
    t.string "name"
    t.integer "mp"
    t.integer "won"
    t.integer "draw"
    t.integer "lose"
    t.integer "gf"
    t.integer "ga"
    t.integer "gd"
    t.integer "points"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.index ["name"], name: "index_teams_on_name", unique: true
  end

  add_foreign_key "matches", "teams", column: "team_a"
  add_foreign_key "matches", "teams", column: "team_b"
  add_foreign_key "results", "matches"
  add_foreign_key "results", "teams"
end
