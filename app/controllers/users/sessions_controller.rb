# app/controllers/users/sessions_controller.rb

class Users::SessionsController < Devise::SessionsController
  # Login işlemini override ediyoruz
  def create
    # Devise/Warden ile kullanıcı kimlik doğrulama
    self.resource = warden.authenticate!(auth_options)
    
    # Başarılı girişte JWT token'ı Authorization header'da döndürülür.
    # sign_in çağrısı yapılmadığı sürece token dispatch gerçekleşmez.
    sign_in(resource_name, resource)
    
    render json: {
        status: { code: 200, message: 'Giriş başarılı (JWT Dispatching).' },
        data: UserSerializer.new(resource).serializable_hash[:data][:attributes]
    }, status: :ok
  end

  # Çıkış başarılı olduğunda (Zaten doğru çalışıyor)
  def respond_to_on_destroy
    # Bu metot, base Devise controller'dan miras alınmıştır ve JWT revocation'ı tetikler.
    if current_user
      render json: {
        status: 200,
        message: 'Çıkış başarılı.'
      }, status: :ok
    else
      render json: {
        status: 401,
        message: 'Çıkış yaparken bir hata oluştu veya zaten çıkış yapılmış.'
      }, status: :unauthorized
    end
  end
end