require "uri"
require "net/http"
require "json"

namespace :hubspot do
  desc "Create InstallmentPlan custom object schema in Hubspot"
  task create_installment_schema: :environment do
    SCHEMA_URL = "https://api.hubapi.com/crm-object-schemas/v3/schemas"
    access_token = ENV["HUBSPOT_ACCESS_TOKEN"]

    if access_token.blank?
      puts "[ERROR] HUBSPOT_ACCESS_TOKEN environment variable is required"
      exit 1
    end

    object_type = "installment_plan"

    status_options = [
      { label: "Active", value: "active", description: "Plan is currently active", display_order: 1, hidden: false },
      { label: "Completed", value: "completed", description: "Plan has been completed", display_order: 2, hidden: false },
      { label: "Overdue", value: "overdue", description: "Plan has overdue payments", display_order: 3, hidden: false },
      { label: "Cancelled", value: "cancelled", description: "Plan has been cancelled", display_order: 4, hidden: false }
    ]

    properties_to_create = [
      { name: "plan_type", label: "Plan Type", type: "string", fieldType: "text",
        groupName: "installment_plan_information", description: "Type of installment plan" },
      { name: "amount_financed", label: "Amount Financed", type: "number", fieldType: "number",
        groupName: "installment_plan_information", description: "Total amount being financed" },
      { name: "monthly_payment", label: "Monthly Payment", type: "number", fieldType: "number",
        groupName: "installment_plan_information", description: "Monthly payment amount" },
      { name: "interest_rate", label: "Interest Rate", type: "number", fieldType: "number",
        groupName: "installment_plan_information", description: "Interest rate percentage" },
      {
        name: "status", label: "Status", type: "enumeration", fieldType: "select",
        groupName: "installment_plan_information",
        options: status_options.map do |option|
          { label: option[:label], value: option[:value], description: option[:description],
            displayOrder: option[:display_order], hidden: option[:hidden] }
        end,
        description: "Current status of the installment plan"
      },
      { name: "start_date", label: "Start Date", type: "date", fieldType: "date",
        groupName: "installment_plan_information", description: "Start date of the installment plan" },
      { name: "end_date", label: "End Date", type: "date", fieldType: "date",
        groupName: "installment_plan_information", description: "End date of the installment plan" }
    ]

    labels = { singular: "Installment Plan", plural: "Installment Plans" }

    schema = {
      name: object_type,
      labels: labels,
      properties: properties_to_create,
      associatedObjects: [ "CONTACT" ],
      primaryDisplayProperty: "monthly_payment",
      requiredProperties: %w[plan_type amount_financed monthly_payment],
      searchableProperties: %w[plan_type status start_date end_date],
      secondaryDisplayProperties: %w[amount_financed status],
      metaType: "PORTAL_SPECIFIC"
    }

    # TODO: Use the Hubspot API client instead of Net::HTTP (Currently getting some weird error)
    url = URI(SCHEMA_URL)
    http = Net::HTTP.new(url.host, url.port)
    http.use_ssl = true

    request = Net::HTTP::Post.new(url)
    request["Content-Type"] = "application/json"
    request["Authorization"] = "Bearer #{access_token}"
    request.body = schema.to_json

    begin
      response = http.request(request)
      body = JSON.parse(response.body) rescue { "raw_body" => response.body }

      if response.is_a?(Net::HTTPSuccess)
        puts "[SUCCESS] InstallmentPlan schema created successfully!"
      else
        puts "[ERROR] Failed to create InstallmentPlan schema."
        puts "Status Code: #{response.code}"
        puts "Response Body: #{JSON.pretty_generate(body)}"
      end
    rescue => e
      puts "[EXCEPTION] Something went wrong while creating schema: #{e.message}"
      puts e.backtrace.join("\n")
      exit 1
    end
  end
end
