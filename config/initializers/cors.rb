Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    # React uygulamasına izin ver (Cypress'in çalıştığı port da burasıdır)
    origins 'http://localhost:5173' 

    resource '*',
      headers: :any,
      methods: [:get, :post, :put, :patch, :delete, :options, :head],
      # KRİTİK: Authorization başlığını dışarıya açıyoruz.
      expose: ['Authorization'] 
  end
end