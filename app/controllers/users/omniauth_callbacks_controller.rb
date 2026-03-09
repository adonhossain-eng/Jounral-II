# frozen_string_literal: true

class Users::OmniauthCallbacksController < Devise::OmniauthCallbacksController
  # This method name MUST match the provider symbol :google_oauth2
  def google_oauth2
    # 1. Call the model method to find or create the user
    @user = User.from_omniauth(request.env['omniauth.auth'])

    if @user.persisted?
      # 2. Success: Sign in and redirect the user
      flash[:notice] = I18n.t 'devise.omniauth_callbacks.success', kind: 'Google'
      sign_in_and_redirect @user, event: :authentication
    else
      # 3. Failure: Store data and redirect to sign-up page
      session['devise.google_data'] = request.env['omniauth.auth'].except('extra')
      redirect_to new_user_registration_url
    end
  end
end