# frozen_string_literal: true
require 'sinatra/base'
require 'sinatra/namespace'
require_relative '../routes/router_manager'
require_relative '../lib/database'

class Server < Sinatra::Base
  configure do
    set :views, File.expand_path('../../views', __dir__)
  end

  register Sinatra::Namespace
  register RouterManager
end
