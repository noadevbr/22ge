# Rakefile
require "dotenv"
Dotenv.load

require "sinatra/activerecord/rake"
require_relative "./src/base/22ge"
require_relative "./src/lib/database"

desc "Inicia o servidor Sinatra (Server)"
task :server do
  Database.connect
  Server.run! port: 4567, bind: "0.0.0.0"
end

desc "Inicia o servidor em modo desenvolvimento com hot reload (Rerun)"
task "server:dev" do
  sh "rerun --dir src --pattern '**/*.{rb,erb,yml,env}' -- bundle exec rake server"
end
