require 'ostruct'

class Hubspot::ContactsController < ApplicationController
  # before_action :authenticate_hubspot
  HUBSPOT_ACCESS_TOKEN = ENV['HUBSPOT_ACCESS_TOKEN'] || 'pat-na2-0466cf31-34b3-4cd2-a853-aaa47b3e2204'

  def index
    begin
      @contacts = hubspot_client.crm.contacts.basic_api.get_page(
        limit: 100,
        properties: %w[firstname lastname email phone company]
      ).results
    rescue StandardError => e
      flash[:error] = "Error fetching contacts: #{e.message}"
      @contacts = []
    end
  end

  def new
    @contact = ::OpenStruct.new
  end

  def create
    properties = {
      email: params[:contact][:email],
      firstname: params[:contact][:firstname],
      lastname: params[:contact][:lastname]
    }

    contact_input = {
      properties: properties
    }

    begin
      response = hubspot_client.crm.contacts.basic_api.create(
        simple_public_object_input_for_create: contact_input
      )
      Rails.logger.info "Response: #{response.inspect}"
      redirect_to hubspot_contacts_path, notice: "Contact created successfully"
    rescue StandardError => e
      flash[:error] = "Error creating contact: #{e.message}"
      Rails.logger.error "Error creating contact: #{e.message}"
      render :new
    end
  end

  private

  def hubspot_client
    # @hubspot_client ||= Hubspot::Client.new(access_token: session[:hubspot_token])
    @hubspot_client ||= Hubspot::Client.new(access_token: HUBSPOT_ACCESS_TOKEN)
  end

  # This is commented out because currently we are using private app in hubspot which does not require omniauth flow
  # def authenticate_hubspot
  #   unless session[:hubspot_token]
  #     redirect_to root_path, notice: "Please authenticate with HubSpot first"
  #   end
  # end

  def contact_params
    params.require(:contact).permit(:firstname, :lastname, :email, :phone, :company)
  end
end
