# Uncomment it if you have a public app in hubspot
#
# class AuthController < ApplicationController
#   def hubspot_callback
#     auth = request.env['omniauth.auth']
#
#     if auth&.credentials&.token
#       session[:hubspot_token] = auth.credentials.token
#       session[:hubspot_refresh_token] = auth.credentials.refresh_token if auth.credentials.refresh_token
#       session[:hubspot_expires_at] = auth.credentials.expires_at if auth.credentials.expires_at
#
#       redirect_to hubspot_contacts_path, notice: 'Successfully connected to HubSpot!'
#     else
#       redirect_to root_path, alert: 'Failed to authenticate with HubSpot'
#     end
#   end
#
#   def failure
#     flash[:error] = "Authentication failed: #{params[:message]}"
#     logger.error "Authentication failure: #{params[:message]}"
#     redirect_to root_path
#   end
#
#   def destroy
#     session.delete(:hubspot_token)
#     session.delete(:hubspot_refresh_token)
#     session.delete(:hubspot_expires_at)
#     redirect_to root_path, notice: 'Logged out successfully'
#   end
# end
