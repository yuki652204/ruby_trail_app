class Work < ApplicationRecord
  TYPES = %w[trail travel].freeze

  validates :mountain, presence: true
  validates :work_type, inclusion: { in: TYPES }
  validates :distance, numericality: { greater_than: 0 }, if: :trail?
  validates :time_min, numericality: { greater_than: 0 }, if: :trail?

  before_save :calculate_pace, if: :trail?

  def trail?
    work_type == "trail"
  end

  def travel?
    work_type == "travel"
  end

  private

  def calculate_pace
    self.pace = (time_min.to_f / distance).round(2)
  end
end