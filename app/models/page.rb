class Page < ApplicationRecord
  has_many :results, dependent: :destroy
  validates :name, :url, :check_type, :selector, presence: true
  validates :match_text, presence: { if: -> { check_type == "text" } }

  def run_check!
    scraper = Scraper.new(url)

    success = case check_type
    when "text"
                scraper.text(selector: selector).downcase == match_text.downcase
    when "exists"
                scraper.present?(selector: selector)
    when "not_exists"
                !scraper.present?(selector: selector)
    end

    results.create(success: success)
  end
end
