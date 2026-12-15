class TrendsController < ApplicationController
  def index

    linux_ids =
      TechKeyword
        .where("name like ?", "linux%")
        .pluck(:id)

    ai_ids =
      TechKeyword
        .where(name: [
          "ai",
          "chatgpt",
          "copilot",
          "claude",
          "gemini",
          "llm",
          "openai",
          "rag",
          "agent"
        ])
        .pluck(:id)

    leak_ids =
      TechKeyword
        .where("name like ?", "情報漏洩%")
        .pluck(:id)

    vuln_linux_ids =
      TechKeyword.where(
        "name ILIKE ? OR
         name ILIKE ? OR
         name ILIKE ?",
        "%脆弱性%",
        "%kernel%",
        "%cve%"
      ).pluck(:id)

    @linux =
      TechTrend
        .where(keyword_id: linux_ids)
        .group(:date)
        .order(:date)
        .average(:score)

    @ai =
      TechTrend
        .where(keyword_id: ai_ids)
        .group(:date)
        .order(:date)
        .average(:score)

    @leak =
      TechTrend
        .where(keyword_id: leak_ids)
        .group(:date)
        .order(:date)
        .average(:score)

    @linux_vuln =
      TechTrend
        .where(keyword_id: vuln_linux_ids)
        .group(:date)
        .order(:date)
        .average(:score)

    linux_vuln_values =
      @linux_vuln.values.map(&:to_f)

    @linux_vuln_current =
      linux_vuln_values[-1] || 0

    @linux_vuln_previous =
      linux_vuln_values[-2] || 0

    @linux_vuln_change =
      if linux_vuln_values.size >= 2 &&
         @linux_vuln_previous != 0

        (
          (@linux_vuln_current -
           @linux_vuln_previous) /
          @linux_vuln_previous
        ) * 100

      else
        0
      end


    # Linux変化率

    linux_values = @linux.values.map(&:to_f)

     @linux_current =
       linux_values[-1] || 0

    @linux_previous =
      linux_values[-2] || 0

     @linux_change =
    if linux_values.size >= 2 &&
       @linux_previous != 0

      (
        (@linux_current - @linux_previous) /
        @linux_previous
       ) * 100

    else
      0
     end

    # AI変化率

    ai_values = @ai.values.map(&:to_f)

    @ai_current =
      ai_values[-1] || 0

    @ai_previous =
      ai_values[-2] || 0

    @ai_change =
    if ai_values.size >= 2 &&
       @ai_previous != 0

      (
        (@ai_current - @ai_previous) /
        @ai_previous
      ) * 100

    else
      0
    end

    # 情報漏洩変化率

    leak_values = @leak.values.map(&:to_f)

    @leak_current =
      leak_values[-1] || 0

    @leak_previous =
      leak_values[-2] || 0

    @leak_change =
    if leak_values.size >= 2 &&
       @leak_previous != 0

      (
        (@leak_current - @leak_previous) /
        @leak_previous
      ) * 100

    else
      0
    end

    @new_keywords =
      TechKeyword
        .where(
          "created_at > ?",
          7.days.ago
        )
        .order(created_at: :desc)
        .limit(30)

    @top_linux_keywords =
      TechKeyword
        .where("name like ?", "linux%")
        .joins(:tech_trends)
        .group("tech_keywords.id")
        .order("MAX(tech_trends.score) DESC")
        .limit(5)

  end
end