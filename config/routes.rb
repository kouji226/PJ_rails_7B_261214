# config\routes.rb


Rails.application.routes.draw do

  get 'trends/index'
  namespace :admin do

    # ✅ Tech系
    resources :tech_keywords, only: [:index]
    resources :tech_candidates, only: [:index, :update]

    # ✅ dashboard
    get 'dashboard/inventory_value'
    get 'dashboard/profit'

    # ✅ issues
    resources :issues, only: [:index] do
      collection do
        post :generate_june_first_day
        post :generate_june_first_day_movements
        post :generate_daily
      end
    end

  end

  # ★260716_追加（Topページを articles#index にする）
  root "articles#index"

  # ==============================
  # 記事管理
  # ==============================
  resources :articles
  resources :analysis, only: [:index, :show]

  # ==============================
  # 情報ページ
  # ==============================
  get 'specification', to: 'pages#specification'
  get 'sap', to: 'pages#sap'
  get 'logic', to: 'pages#logic'

  # ==============================
  # 計算機能
  # ==============================
  get 'calculator', to: 'pages#calculator'
  post 'calculator', to: 'pages#calculate'

  # ==============================
  # シミュレーション
  # ==============================
  get  "simulation",      to: "pages#simulation"
  post "simulation/calc", to: "pages#simulation_calc", as: "simulation_calc"

end

# =========================================
# URL一覧（参考）
# =========================================
# /admin/issues     出庫データ一覧
# /articles         記事管理
# /specification    仕様書
# /sap              SAP説明
# /logic            計算ロジック
# /calculator       計算フォーム
# /simulation       安全在庫シミュレーション
# =========================================
