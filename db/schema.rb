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

ActiveRecord::Schema.define(version: 2026_11_18_044635) do

  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "articles", force: :cascade do |t|
    t.string "title"
    t.text "body"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
  end

  create_table "auth_group", id: :serial, force: :cascade do |t|
    t.string "name", limit: 150, null: false
    t.index ["name"], name: "auth_group_name_key", unique: true
  end

  create_table "auth_group_permissions", id: :serial, force: :cascade do |t|
    t.integer "group_id", null: false
    t.integer "permission_id", null: false
    t.index ["group_id", "permission_id"], name: "auth_group_permissions_group_id_permission_id_0cd325b0_uniq", unique: true
    t.index ["group_id"], name: "auth_group_permissions_group_id_b120cbf9"
    t.index ["permission_id"], name: "auth_group_permissions_permission_id_84c5c92e"
  end

  create_table "auth_permission", id: :serial, force: :cascade do |t|
    t.integer "content_type_id", null: false
    t.string "codename", limit: 100, null: false
    t.string "name", limit: 255, null: false
    t.index ["content_type_id", "codename"], name: "auth_permission_content_type_id_codename_01ab375a_uniq", unique: true
    t.index ["content_type_id"], name: "auth_permission_content_type_id_2f476e4b"
  end

  create_table "auth_user", id: :serial, force: :cascade do |t|
    t.string "password", limit: 128, null: false
    t.datetime "last_login"
    t.boolean "is_superuser", null: false
    t.string "username", limit: 150, null: false
    t.string "last_name", limit: 150, null: false
    t.string "email", limit: 254, null: false
    t.boolean "is_staff", null: false
    t.boolean "is_active", null: false
    t.datetime "date_joined", null: false
    t.string "first_name", limit: 150, null: false
    t.index ["username"], name: "auth_user_username_key", unique: true
  end

  create_table "auth_user_groups", id: :serial, force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "group_id", null: false
    t.index ["group_id"], name: "auth_user_groups_group_id_97559544"
    t.index ["user_id", "group_id"], name: "auth_user_groups_user_id_group_id_94350c0c_uniq", unique: true
    t.index ["user_id"], name: "auth_user_groups_user_id_6a12ed8b"
  end

  create_table "auth_user_user_permissions", id: :serial, force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "permission_id", null: false
    t.index ["permission_id"], name: "auth_user_user_permissions_permission_id_1fbb5f2c"
    t.index ["user_id", "permission_id"], name: "auth_user_user_permissions_user_id_permission_id_14a6b632_uniq", unique: true
    t.index ["user_id"], name: "auth_user_user_permissions_user_id_a95ead1b"
  end

  create_table "crawled_pages", id: :serial, force: :cascade do |t|
    t.text "url"
    t.string "title", limit: 255
    t.integer "http_status"
    t.integer "depth"
    t.datetime "created_at", default: -> { "CURRENT_TIMESTAMP" }
  end

  create_table "django_admin_log", id: :serial, force: :cascade do |t|
    t.text "object_id"
    t.string "object_repr", limit: 200, null: false
    t.integer "action_flag", limit: 2, null: false
    t.text "change_message", null: false
    t.integer "content_type_id"
    t.integer "user_id", null: false
    t.datetime "action_time", null: false
    t.index ["content_type_id"], name: "django_admin_log_content_type_id_c4bce8eb"
    t.index ["user_id"], name: "django_admin_log_user_id_c564eba6"
    t.check_constraint "action_flag >= 0", name: "django_admin_log_action_flag_check"
  end

  create_table "django_content_type", id: :serial, force: :cascade do |t|
    t.string "app_label", limit: 100, null: false
    t.string "model", limit: 100, null: false
    t.index ["app_label", "model"], name: "django_content_type_app_label_model_76bd3d3b_uniq", unique: true
  end

  create_table "django_migrations", id: :serial, force: :cascade do |t|
    t.string "app", limit: 255, null: false
    t.string "name", limit: 255, null: false
    t.datetime "applied", null: false
  end

  create_table "django_session", primary_key: "session_key", id: { type: :string, limit: 40 }, force: :cascade do |t|
    t.text "session_data", null: false
    t.datetime "expire_date", null: false
    t.index ["expire_date"], name: "django_session_expire_date_a5c62663"
  end

  create_table "goods_receipts", force: :cascade do |t|
    t.bigint "item_id", null: false
    t.bigint "warehouse_id", null: false
    t.integer "quantity"
    t.date "received_on"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.integer "unit_price"
    t.bigint "total_price"
    t.index ["item_id"], name: "index_goods_receipts_on_item_id"
    t.index ["warehouse_id"], name: "index_goods_receipts_on_warehouse_id"
  end

  create_table "greeting_crawltarget", id: :bigint, default: nil, force: :cascade do |t|
    t.string "start_url", limit: 500, null: false
    t.string "scope_url", limit: 500, null: false
    t.integer "max_depth", null: false
    t.integer "max_pages", null: false
    t.datetime "created_at", null: false
  end

  create_table "history_items", id: :serial, force: :cascade do |t|
    t.string "item_name", limit: 255
    t.text "item_value"
    t.datetime "created_at", default: -> { "CURRENT_TIMESTAMP" }
  end

  create_table "inventory_snapshots", force: :cascade do |t|
    t.bigint "item_id", null: false
    t.bigint "warehouse_id", null: false
    t.integer "quantity"
    t.date "recorded_on"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.bigint "total_value"
    t.index ["item_id"], name: "index_inventory_snapshots_on_item_id"
    t.index ["warehouse_id"], name: "index_inventory_snapshots_on_warehouse_id"
  end

  create_table "items", force: :cascade do |t|
    t.string "code"
    t.string "name"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.integer "unit_price"
  end

  create_table "material_issues", force: :cascade do |t|
    t.date "issue_date"
    t.string "material_code"
    t.float "quantity"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
  end

  create_table "purchase_orders", force: :cascade do |t|
    t.bigint "item_id", null: false
    t.bigint "warehouse_id", null: false
    t.integer "quantity"
    t.date "ordered_on"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.index ["item_id"], name: "index_purchase_orders_on_item_id"
    t.index ["warehouse_id"], name: "index_purchase_orders_on_warehouse_id"
  end

  create_table "qs_histories", id: :serial, force: :cascade do |t|
    t.text "query_text"
    t.datetime "created_at", default: -> { "CURRENT_TIMESTAMP" }
  end

  create_table "scrape_histories", id: :serial, force: :cascade do |t|
    t.text "url"
    t.string "status", limit: 50
    t.datetime "created_at", default: -> { "CURRENT_TIMESTAMP" }
  end

  create_table "stock_outs", force: :cascade do |t|
    t.bigint "item_id", null: false
    t.bigint "warehouse_id", null: false
    t.integer "quantity"
    t.date "occurred_on"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.integer "unit_price"
    t.bigint "total_price"
    t.index ["item_id"], name: "index_stock_outs_on_item_id"
    t.index ["warehouse_id"], name: "index_stock_outs_on_warehouse_id"
  end

  create_table "tech_articles", force: :cascade do |t|
    t.integer "keyword_id"
    t.string "title"
    t.string "url"
    t.text "content"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
  end

  create_table "tech_candidates", force: :cascade do |t|
    t.string "name"
    t.boolean "selected"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
  end

  create_table "tech_keyword_relations", force: :cascade do |t|
    t.bigint "parent_keyword_id"
    t.bigint "child_keyword_id"
    t.integer "rank"
    t.datetime "discovered_at"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
  end

  create_table "tech_keywords", force: :cascade do |t|
    t.string "name"
    t.integer "category_id"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.index ["name"], name: "index_tech_keywords_on_name", unique: true
  end

  create_table "tech_trends", force: :cascade do |t|
    t.integer "keyword_id"
    t.date "date"
    t.integer "score"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.index ["keyword_id", "date"], name: "idx_trends_keyword_date", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.string "name"
    t.integer "age"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
  end

  create_table "warehouses", force: :cascade do |t|
    t.string "code"
    t.string "name"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
  end

  add_foreign_key "auth_group_permissions", "auth_group", column: "group_id", name: "auth_group_permissions_group_id_fkey"
  add_foreign_key "auth_group_permissions", "auth_permission", column: "permission_id", name: "auth_group_permissions_permission_id_fkey"
  add_foreign_key "auth_permission", "django_content_type", column: "content_type_id", name: "auth_permission_content_type_id_fkey"
  add_foreign_key "auth_user_groups", "auth_group", column: "group_id", name: "auth_user_groups_group_id_fkey"
  add_foreign_key "auth_user_groups", "auth_user", column: "user_id", name: "auth_user_groups_user_id_fkey"
  add_foreign_key "auth_user_user_permissions", "auth_permission", column: "permission_id", name: "auth_user_user_permissions_permission_id_fkey"
  add_foreign_key "auth_user_user_permissions", "auth_user", column: "user_id", name: "auth_user_user_permissions_user_id_fkey"
  add_foreign_key "django_admin_log", "auth_user", column: "user_id", name: "django_admin_log_user_id_fkey"
  add_foreign_key "django_admin_log", "django_content_type", column: "content_type_id", name: "django_admin_log_content_type_id_fkey"
  add_foreign_key "goods_receipts", "items"
  add_foreign_key "goods_receipts", "warehouses"
  add_foreign_key "inventory_snapshots", "items"
  add_foreign_key "inventory_snapshots", "warehouses"
  add_foreign_key "purchase_orders", "items"
  add_foreign_key "purchase_orders", "warehouses"
  add_foreign_key "stock_outs", "items"
  add_foreign_key "stock_outs", "warehouses"
  add_foreign_key "tech_keyword_relations", "tech_keywords", column: "child_keyword_id"
  add_foreign_key "tech_keyword_relations", "tech_keywords", column: "parent_keyword_id"
end
