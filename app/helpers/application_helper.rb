# アプリケーション全体で使うヘルパー。
module ApplicationHelper
  # ページごとの完全なタイトルを返す。
  #
  # page_title:: ページのタイトル
  # 戻り値:: "Vote | ページのタイトル"。ページのタイトルが空なら "Vote"
  def full_title(page_title)
    base_title = "Vote"
    page_title.blank? ? base_title : "#{base_title} | #{page_title}"
  end
end
