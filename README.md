#  22GE — Base Ruby com Sinatra

> Uma base para APIs em Ruby, usando **Sinatra**, **ActiveRecord** e **PostgreSQL**  
> Pensada pra quem quer começar rápido.

---

## 🚀 Stack


[Ruby 3.4+](https://www.ruby-lang.org/) | Linguagem base 

[Sinatra 4](https://sinatrarb.com/) | Framework web 

[ActiveRecord](https://guides.rubyonrails.org/active_record_basics.html) | ORM para Ruby

[Puma](https://puma.io/) | Servidor HTTP

[Dotenv](https://github.com/bkeepers/dotenv) | Gerenciamento de variáveis de ambiente

[Rerun](https://github.com/alexch/rerun) | Hot reload para desenvolvimento

---

## ⚙️ Configuração

1. **Clone o projeto**
  ```bash
     git clone https://github.com/noadevbr/22ge.git
    cd 22ge
  ```

2. **Instale as dependências**

   ```bash
   bundle install
   ```

3. **Crie o banco de dados**

   ```bash
   bundle exec rake db:create
   bundle exec rake db:migrate
   ```

---

## 💻 Rodando o servidor

### Modo normal

```bash
bundle exec rake server
```

### Modo desenvolvimento

```bash
bundle exec rake server:dev
```

---

## 🧠 Estrutura de rotas

Cada módulo pode registrar seu própria rota.

Exemplo:

```ruby
# src/routes/home/router.rb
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

```

E o `RouterManager` você precisa colocar sua rota, exemplo usando esse HomeRouter:

```ruby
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
```

---

## 🧩 Rake Tasks disponíveis

| Comando           | Descrição                         |
| ----------------- | --------------------------------- |
| `rake server`     | Inicia o servidor normalmente     |
| `rake server:dev` | Inicia com hot reload (rerun)     |

---

## 🛠️ Testando a API

Com o servidor rodando em `http://localhost:4567`, teste com:

```bash
curl -X GET http://localhost:4567/
```
---

## 🌹 Licença

Este projeto é open source, feito com 💖 pela Noa.