class UserSerializer
  include JSONAPI::Serializer
  attributes :id, :email, :created_at, :updated_at
  # İleride rolleri eklediğimizde buraya ekleyeceğiz.
  # attributes :id, :email, :role, :created_at, :updated_at
end