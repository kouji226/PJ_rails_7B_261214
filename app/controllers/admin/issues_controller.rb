# app\controllers\admin\issues_controller.rb

class Admin::IssuesController < ApplicationController
  def index
    @items = Item.all

    @item_id = params[:item_id].presence ||
               StockOut.distinct.pluck(:item_id).first
    
    @issues = StockOut.where(item_id: @item_id)
    @receipts = GoodsReceipt.where(item_id: @item_id)

    # ✅ CSV対象日（最初に定義）
    @target_date = params[:date].presence ||
               Date.today.to_s
    @target_date = Date.parse(@target_date)


    # ✅ CSVパス（その後に使う）
    @csv_issue_path   = Rails.root.join("tmp", "#{@target_date}_issue.csv")
    @csv_receipt_path = Rails.root.join("tmp", "#{@target_date}_receipt.csv")

    # ✅ 日付フィルタ
    if params[:from].present?
      @issues = @issues.where("occurred_on >= ?", params[:from])
      @receipts = @receipts.where("received_on >= ?", params[:from])
    end

    if params[:to].present?
      @issues = @issues.where("occurred_on <= ?", params[:to])
      @receipts = @receipts.where("received_on <= ?", params[:to])
    end

    @issues = @issues.includes(:item).order(occurred_on: :desc)
    @receipts = @receipts.includes(:item).order(received_on: :desc)

    # ✅ 在庫グラフ
    @labels, @values, @value_data =
      StockCalculator.new(@item_id, params[:from], params[:to]).call

    # ✅ 全体件数（追記）
    @issue_count = StockOut.count
    @receipt_count = GoodsReceipt.count
    @item_count = Item.count

    @alerts = InventoryAnomalyDetector.call(@target_date)
    end   # ✅ ←これが必要（indexを閉じる）

  # ✅ ここが新規追加
  def generate_june_first_day
    BuildJuneSnapshot.new.call
    redirect_to admin_issues_path,
                notice: "6月1日の在庫スナップショットを生成しました"
  end

  def generate_june_first_day_movements
    GenerateDailyMovements.call(Date.new(2026,6,1))

    redirect_to admin_issues_path(
      from: params[:from],
      to: params[:to],
      item_id: params[:item_id]
    ), notice: "6月1日の入出庫データを生成しました"
  end

  
  def generate_daily
    date = Date.parse(params[:date])

    GenerateDailyMovements.call(date)

    redirect_to admin_issues_path(
      from: params[:from],
      to: params[:to],
      item_id: params[:item_id]
    ), notice: "#{date} の入出庫データを生成しました"

    Rails.logger.debug "labels=#{@labels}"
    Rails.logger.debug "values=#{@values}"
    # Rails.logger.debug "value_labels=#{@value_labels}" #260629_del
    Rails.logger.debug "value_data=#{@value_data}"
  end

end