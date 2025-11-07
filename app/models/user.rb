class User < ApplicationRecord
  include Devise::JWT::RevocationStrategies::JTIMatcher
  # Rol tablosu string olarak tutuluyor (migration ile :string olarak eklendi).
  # ActiveRecord enum söz dizimi Rails 6+ ile string değerleri doğrudan eşleyebilir:
  # enum role: { employee: 'employee', manager: 'manager', admin: 'admin' }
  # Varsayılan değeri migration zaten 'employee' olarak belirliyor.
  # Use explicit two-argument form to avoid any keyword/kwargs parsing ambiguity
  enum :role, { employee: 'employee', manager: 'manager', admin: 'admin' }

  # Bir kullanıcı birden çok vardiyaya sahip olabilir
  has_many :shifts, dependent: :destroy, inverse_of: :user

  # Rol validasyonu (ilave güvenlik/temsili kullanım için)
  validates :role, presence: true, inclusion: { in: %w[employee manager admin] }

  # Devise Modülleri
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :jwt_authenticatable, jwt_revocation_strategy: self
end