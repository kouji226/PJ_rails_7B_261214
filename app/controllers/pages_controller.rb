# app\controllers\pages_controller.rb

class PagesController < ApplicationController

  def specification
  end

  def sap
  end

  def logic
  end

  def calculator
  end

  def calculate
    # --- ① 入力取得 ---
    demands = params[:demands].present? ? params[:demands].split(",").map(&:to_f) : []
    lead_time = params[:lead_time].to_f
    sigma_lt = params[:sigma_lt].to_f
    z = params[:z].to_f
    alpha_input = params[:alpha].to_f

    # --- ② 平均（データがあれば計算） ---
    if demands.any?
      mu = demands.sum / demands.size

      variance = demands.map { |d| (d - mu) ** 2 }.sum / demands.size
      sigma_d = Math.sqrt(variance)
    else
      mu = 0
      sigma_d = 0
    end

    # --- ③ αの扱い（★ここが今回の核心） ---

    # Phase1: 手動α（現状）
    alpha = alpha_input

    # Phase2/3: 将来用（260514＿コメント）
    # alpha = z * Math.sqrt(
    #   (sigma_d / mu) ** 2 +
    #   (sigma_lt / lead_time) ** 2
    # ) if mu > 0 && lead_time > 0

    # --- ④ 安全在庫 ---
    safety_stock = mu * lead_time * alpha

    # --- ⑤ 総在庫 ---
    total_stock = mu * lead_time * (1 + alpha)

    # --- ⑥ 表示 ---
    @mu = mu
    @sigma_d = sigma_d
    @alpha = alpha
    @safety_stock = safety_stock
    @total_stock = total_stock

    render :calculator
  end


  # ======================
  # ★260518_追加（Step3）
  # ======================

  # ① 初期画面
  def simulation
  end

  # ② 計算処理
  def simulation_calc
    demands = params[:demands].present? ? params[:demands].split(",").map(&:to_f) : []
    lead_time = params[:lead_time].to_f

    mu = demands.any? ? demands.sum / demands.size : 0

    years = params[:years].to_f
    @lifetime_demand = mu * 365 * years

    # ★ α3パターン
    alphas = [0.1, 0.2, 0.3]

    @results = alphas.map do |a|
      {
        alpha: a,
        safety_stock: mu * lead_time * a,
        total_stock: mu * lead_time * (1 + a),

        # ★ 仮：欠品リスク（逆相関）
        risk: (1.0 - a).round(2),

       # ★ 仮：コスト（比例）
        cost: (mu * lead_time * (1 + a)).round(0)
      }
    end

    @mu = mu

    render :simulation
  end

end
