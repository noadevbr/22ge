# frozen_string_literal: true

require 'sinatra/base'
require 'sinatra/namespace'

module HomeRouter
  PREFIX = '/'

  def self.registered(app)
    app.get '/' do 
      content_type :json

      { hello: "world" }.to_json
    end
  end
end
