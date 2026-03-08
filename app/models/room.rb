class Room < ApplicationRecord
  belongs_to :user
  has_one_attached :image
  #Active Storage の「1対1の添付ファイル」機能を有効にする宣言

  validates :name, presence: true
  validates :description, presence: true
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 1 }
  validates :address, presence: true

end
