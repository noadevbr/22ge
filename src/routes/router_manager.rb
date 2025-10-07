# frozen_string_literal: true

require_relative './home/router'

module RouterManager
  def self.registered(app)
    routers = [
      HomeRouter
    ]

    routers.each do |router|
      prefix = router.const_get(:PREFIX)
      app.namespace(prefix) { register router }

      puts "✅ Router carregado: #{router} (prefix: #{prefix})"
    end
  end
end
