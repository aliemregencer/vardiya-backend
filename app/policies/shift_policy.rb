class ShiftPolicy < ApplicationPolicy
  # scope metodu, kullanıcının hangi kayıtları görmesine izin verildiğini belirler.
  class Scope < Scope
    def resolve
      if user.manager? # Yönetici, tüm vardiyaları görebilir.
        scope.all
      else # Çalışan, sadece yayımlanmış kendi vardiyalarını görebilir.
        scope.where(user: user, is_published: true)
      end
    end
  end

  # Yönetici, vardiya oluşturabilir.
  def create?
    user.manager?
  end

  # Yayımlanmamış bir vardiyayı yalnızca yöneticiler düzenleyebilir.
  def update?
    user.manager? && !record.is_published?
  end

  # Yayımlanmamış bir vardiyayı yalnızca yöneticiler silebilir.
  def destroy?
    user.manager? && !record.is_published?
  end
end