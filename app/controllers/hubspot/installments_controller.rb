require "ostruct"

class Hubspot::InstallmentsController < ApplicationController
  HUBSPOT_ACCESS_TOKEN = ENV["HUBSPOT_ACCESS_TOKEN"]
  OBJECT_TYPE_ID = "2-172898984" # Schema object type id for installments, retrieved from the /crm/v3/schemas endpoint

  def index
    begin
      @installments = list_installments
    rescue StandardError => e
      logger.error "Error fetching installments: #{e.message}"
      flash[:error] = "Error fetching installments: #{e.message}"
      @installments = []
    end
  end

  def new
    @installment = ::OpenStruct.new
  end

  def create
    properties = {
      plan_type: params[:installment][:plan_type],
      status: params[:installment][:status],
      amount_financed: params[:installment][:amount_financed],
      monthly_payment: params[:installment][:monthly_payment],
      interest_rate: params[:installment][:interest_rate],
      start_date: params[:installment][:start_date],
      end_date: params[:installment][:end_date]
    }

    options = {
      method: "POST",
      path: "/crm/v3/objects/#{OBJECT_TYPE_ID}",
      body: { properties: properties }
    }

    begin
      res = hubspot_client.api_request(options)
      res = JSON.parse res.body
      Rails.logger.info "Parsed Response: #{res}"

      if response["id"].present? || response["properties"].present?
        redirect_to hubspot_installments_path, notice: "Installment plan created successfully"
      else
        flash[:error] = res["message"] || "Error creating installment plan"
        Rails.logger.info "Installments#create failed with error #{res}"
        render :new
      end
    rescue StandardError => e
      flash[:error] = "Error creating contact: #{e.message}"
      Rails.logger.error "Error creating contact: #{e.message}"
      render :new
    end
  end

  private

  def list_installments
    options = {
      method: "GET",
      path: "/crm/v3/objects/#{OBJECT_TYPE_ID}",
      qs: {
        limit: 100,
        properties: %w[plan_type status amount_financed monthly_payment]
      }
    }
    res = hubspot_client.api_request(options)

    response = JSON.parse(res.body)
    response["results"] || []
  end

  def hubspot_client
    @hubspot_client ||= Hubspot::Client.new(access_token: HUBSPOT_ACCESS_TOKEN)
  end
end
