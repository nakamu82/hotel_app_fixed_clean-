class Reservation < ApplicationRecord
  belongs_to :user
  belongs_to :room

  validates :start_date, presence: true
  validates :end_date, presence: true
  validates :people, presence: true, numericality: { greater_than_or_equal_to: 1 }

  validate :start_date_must_be_today_or_later
  validate :end_date_must_be_after_start_date

  private

  def start_date_must_be_today_or_later
    return if start_date.blank? 
    if start_date < Date.today
      errors.add(:start_date)
    end
  end

  def end_date_must_be_after_start_date
    return if start_date.blank? || end_date.blank?
    if end_date <= start_date
      errors.add(:end_date)
    end
  end

end