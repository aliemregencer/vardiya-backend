# app/controllers/users/registrations_controller.rb

class Users::RegistrationsController < Devise::RegistrationsController
  # API only olduğu için bu ayarı tutuyoruz
  skip_before_action :require_no_authentication, only: [:create]
  
  # Kayıt işlemini override ediyoruz
  def create
    build_resource(sign_up_params)

    if resource.save
      if resource.active_for_authentication?
        # Warden'a kullanıcıyı oturumsuz (stateless) olarak kaydetmesini söyler
        sign_up(resource_name, resource)
        
        # Başarılı JSON yanıtı ve JWT token'ı Authorization başlığında döner
        render json: {
          status: { code: 200, message: 'Kayıt başarılı (JWT Dispatching).' },
          data: UserSerializer.new(resource).serializable_hash[:data][:attributes]
        }, status: :ok
      else
        expire_data_after_sign_in!
        render json: {
          status: { message: "Kayıt başarılı. Ancak hesabınız onay bekliyor." }
        }, status: :ok
      end
    else
      clean_up_passwords resource
      set_minimum_password_length
      render json: {
        status: { message: "Kullanıcı oluşturulamadı. #{resource.errors.full_messages.to_sentence}" }
      }, status: :unprocessable_entity
    end
  end
end