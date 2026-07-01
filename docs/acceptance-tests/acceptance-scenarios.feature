Feature: Gestión de productos

Background:
  Given que el sistema MiniShop está en funcionamiento
  And la API está disponible en "/api/products"

Scenario: CA-01-01 - Listar productos
  Given que existen productos registrados
  When el usuario realiza una petición GET a "/api/products"
  Then el sistema responde con HTTP 200
  And devuelve una lista con id, name, price y stock

Scenario: CA-01-02 - Registrar producto correctamente
  Given que el usuario tiene un producto válido
  When realiza una petición POST a "/api/products"
  Then el sistema responde con HTTP 201
  And el producto queda registrado

Scenario: CA-01-03 - Buscar producto existente
  Given que existe un producto con id 1
  When el usuario realiza una petición GET a "/api/products/1"
  Then el sistema responde con HTTP 200
  And devuelve los datos del producto

Scenario: CA-01-04 - Registrar producto con precio inválido
  Given que el precio es menor o igual a cero
  When el usuario intenta registrar el producto
  Then el sistema rechaza la solicitud

Scenario: CA-01-05 - Registrar producto con stock negativo
  Given que el stock es negativo
  When el usuario intenta registrar el producto
  Then el sistema rechaza la solicitud

Scenario: CA-01-06 - Buscar producto inexistente
  Given que no existe un producto con id 9999
  When el usuario consulta "/api/products/9999"
  Then el sistema informa que el producto no existe