class ApplicationController < ActionController::API
  # Devise tarafından sağlanan kimlik doğrulama helpers'larını (örn. current_user) kullanmak için
  include ActionController::Helpers
  
  # Pundit'i yetkilendirme için dahil et
  include Pundit::Authorization # BURASI YENİ EKLENDİ

  # Session Yönetimi
  before_action :disable_session_storage
  
  # Pundit hatalarını yakalamak ve 403 Forbidden cevabı döndürmek için
  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized # BURASI YENİ EKLENDİ


  private

  # JWT için Session/Cookie yazmayı devre dışı bırakır.
  def disable_session_storage
    request.session_options[:skip] = true
  end

  # Yetkilendirme Hatası (Pundit::NotAuthorizedError) için merkezi handler
  def user_not_authorized(exception)
    render json: { 
      status: { code: 403, message: "Bu işlemi yapmaya yetkiniz yok." }
    }, status: :forbidden
  end
end