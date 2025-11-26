Instance {{name}}
Type: {{type}}
Index: {{index}}
Startup:
  - echo "Hello from {{name}}"
  - python -m http.server 8080
