# Uncomment it if you have a public app in hubspot
#
# Rails.application.config.middleware.use OmniAuth::Builder do
#   provider :hubspot,
#            ENV['HUBSPOT_CLIENT_ID'],
#            ENV['HUBSPOT_CLIENT_SECRET'],
#            scope: 'crm.objects.contacts.read',
#            redirect_uri: ENV['HUBSPOT_REDIRECT_URI'] || 'http://localhost:3000/auth/hubspot/callback'
# end
