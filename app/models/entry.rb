class Entry < ApplicationRecord
  validates :name, presence: true, length: { maximum: 100 }
  validates :instagram_handle, presence: true, length: { maximum: 50 }
  validates :spoil_level, presence: true, length: { maximum: 200 }

  scope :recent, -> { order(created_at: :desc) }

  def as_json(options = {})
    super(options.merge(only: %i[id name instagram_handle spoil_level created_at]))
  end
end
