class AddJtiToUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :jti, :string

    # 1. JTI'nın benzersiz (unique) olmasını sağla
    add_index :users, :jti, unique: true
    
    # 2. JTI'nın boş (null) olmamasını sağla ve mevcut/eski kayıtlar için bir varsayılan değer atamaya çalış
    # Bu adım, daha önce oluşturulmuş kullanıcılar (şu an olmasa da ilerde olabilir) için kritiktir.
    change_column_null :users, :jti, false, SecureRandom.uuid 
  end
end