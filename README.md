# Login e Autenticação com Flutter

Projeto didático desenvolvido em Flutter para demonstrar conceitos de autenticação, validação de formulários e controle de sessão em aplicações mobile.

---

## Créditos

Projeto baseado nas orientações do professor **Alexandre**, responsável pela proposta dos desafios e estrutura inicial da aplicação.

---

## O que o projeto faz

- Exibe uma tela de login com validação de formulário
- Simula autenticação com usuários de teste
- Controla estado de autenticação com `ChangeNotifier`
- Redireciona automaticamente para área protegida após login
- Permite logout e retorno à tela de login

---

## Desafios implementados

### ✅ Desafio 1 – Criar usuário adicional
- Adicionado um terceiro usuário no sistema:
    - `admin@etec.sp.gov.br`
- O sistema reconhece o novo login corretamente
- O nome do usuário é exibido na tela protegida

---

### ✅ Desafio 2 – Botão "Limpar"
- Criado botão abaixo do botão **Entrar**
- Limpa os campos de e-mail e senha usando:
    - `_emailController.clear()`
    - `_passwordController.clear()`
- Funciona corretamente antes e após tentativas de login

---

### ✅ Desafio 3 – Mensagem personalizada
- Implementada lógica para diferenciar tipos de usuário
- Exibição de mensagem dinâmica na HomePage:
    - Professor → *"Bem-vindo professor!"*
    - Aluno → *"Bem-vindo aluno!"*
- Interface da tela protegida melhorada com uso de `Card` e ícones

---

## Estrutura do projeto

```text
lib/
  main.dart
  controllers/
    auth_controller.dart
  models/
    app_user.dart
  pages/
    home_page.dart
    login_page.dart
test/
  widget_test.dart
```

---

## Como executar

1. Abra o projeto no VS Code ou Android Studio

2. (Opcional) Regenerar as plataformas:
```bash
flutter create .
```

3. Instalar dependências:
```bash
flutter pub get
```

4. Executar o app:
```bash
flutter run
```

---

## Credenciais de teste

- aluno@etec.sp.gov.br / 123456
- professor@etec.sp.gov.br / 123456
- admin@etec.sp.gov.br / 123456

---

## Próximos passos sugeridos

- Integração com Firebase Authentication
- Persistência de sessão com SharedPreferences
- Cadastro de novos usuários
- Recuperação de senha
- Melhorias de UI/UX  