# frozen_string_literal: true

require 'sinatra/activerecord'
require 'active_record'

class Database
  def self.connect
    ActiveRecord::Base.establish_connection(
      adapter:  'postgresql',
      host:     'localhost',
      username: 'your_username',
      password: 'your_password',
      database: 'your_database_name',
      encoding: 'utf8'
    )
    puts "✅ Conectado ao PostgreSQL (banco: #{ActiveRecord::Base.connection.current_database})"
  rescue StandardError => e
    puts "❌ Erro ao conectar no banco: #{e.message}"
  end
end
