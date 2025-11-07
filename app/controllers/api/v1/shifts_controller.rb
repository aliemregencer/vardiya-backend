class Api::V1::ShiftsController < ApplicationController
  # Her istek için JWT ile kimlik doğrulaması yap
  before_action :authenticate_user! 
  
  # Pundit'ten gelen yetkilendirme metodlarını dahil et
  include Pundit

  # Sadece mevcut kullanıcıya ait vardiyaları, yetkilendirmeye göre getirir.
  def index
    # PolicyScope (resolve metodu) ile yetkili kayıtları getirir.
    @shifts = policy_scope(Shift) 
    render json: @shifts, status: :ok
  end

  # Yalnızca yöneticiler oluşturabilir (Policy tarafından kontrol edilir)
  def create
    # Vardiya, current_user'a bağlanarak oluşturulur
    @shift = current_user.shifts.build(shift_params)
    
    # Pundit yetki kontrolü (create? metodunu çağırır)
    authorize @shift 

    if @shift.save
      render json: @shift, status: :created
    else
      render json: { errors: @shift.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # Güncelleme: Yayımlanmamışsa, yönetici yapabilir (Policy tarafından kontrol edilir)
  def update
    @shift = Shift.find(params[:id])
    
    # Pundit yetki kontrolü (update? metodunu çağırır)
    authorize @shift 

    if @shift.update(shift_params)
      render json: @shift, status: :ok
    else
      render json: { errors: @shift.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # Silme: Yayımlanmamışsa, yönetici yapabilir (Policy tarafından kontrol edilir)
  def destroy
    @shift = Shift.find(params[:id])
    
    # Pundit yetki kontrolü (destroy? metodunu çağırır)
    authorize @shift 

    @shift.destroy
    head :no_content
  end

  private

  def shift_params
    params.require(:shift).permit(:start_time, :end_time, :is_published, :notes)
  end
end