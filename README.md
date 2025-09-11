# Hubspot Integration

## Overview
This application allows you to list and create contacts on HubSpot using the HubSpot API. It's built using Ruby on Rails and the hubspot-api-client gem.
## Features
* List all contacts on HubSpot
* Create new contacts on HubSpot
## Requirements
* Ruby 3.4.5
* Rails 8.0.2
* hubspot-api-client gem
* HubSpot developer account with API key or access token
## Setup
Clone the repository
```bash
  git clone https://github.com/your-repo/hubspot-contact-management.git
```
Install dependencies
```bash
  bundle install
```
###### Set up your HubSpot API credentials
    # Instructions for getting HUBSPOT_ACCESS_TOKEN:
    #
    # Option 1: Private App Token (Recommended for development)
    # 1. Go to HubSpot Settings > Integrations > Private Apps
    # 2. Create a new private app
    # 3. Give it necessary scopes: crm.objects.custom.read, crm.objects.custom.write, crm.schemas.custom.read, crm.schemas.custom.write
    # 4. Copy the access token
    #
    # Option 2: OAuth App Token
    # 1. Use the token from your OAuth flow (session[:hubspot_token])
    # 2. Make sure your OAuth app has the necessary scopes
    #
* Create a new file named .env in the root directory
* Add your HubSpot access token
```bash
  HUBSPOT_ACCESS_TOKEN=your_access_token
```
Start the application
```bash
  rails s
```
## Usage
* ###### List contacts: Visit http://localhost:3000/hubspot/contacts
* ###### Create contact: Visit http://localhost:3000/hubspot/contacts/new
