class SessionsController < ActionController::Base
  protect_from_forgery with: :null_session

  def new
    render inline: <<-HTML
      <h1>Login</h1>
      <form action="/login" method="post">
        <label>Email:</label><br>
        <input type="email" name="email" required><br><br>
        <label>Password:</label><br>
        <input type="password" name="password" required><br><br>
        <input type="submit" value="Login">
      </form>
    HTML
  end

  def create
    user = User.find_by(email: params[:email])
    if user&.valid_password?(params[:password])
      render plain: "Logged in as #{user.email}"
    else
      render plain: "Invalid email or password", status: :unauthorized
    end
  end
end
