# app/models/shift.rb

class Shift < ApplicationRecord
  # Bir vardiya bir kullanıcıya (çalışana) aittir
  belongs_to :user

  # Varsayılan olarak is_published false olsun
  attribute :is_published, :boolean, default: false

  # Zorunlu alanların kontrolü
  validates :start_time, :end_time, presence: true
  
  # End_time'ın start_time'dan sonra olduğunu kontrol eden özel doğrulama
  validate :end_time_must_be_after_start_time

  private

  def end_time_must_be_after_start_time
    return unless start_time.present? && end_time.present?
    
    if end_time <= start_time
      errors.add(:end_time, "bitiş zamanı başlangıç zamanından sonra olmalıdır")
    end
  end
end