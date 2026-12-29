require "spec"
require "../src/whatsapp_webhook"

describe WhatsAppWebhook do
  it "reads text bodies" do
    payload = %({"entry":[{"changes":[{"value":{"messages":[{"text":{"body":"Hello"}}]}}]}]})
    WhatsAppWebhook.text_bodies(payload).should eq(["Hello"])
  end

  it "reads statuses" do
    payload = %({"entry":[{"changes":[{"value":{"statuses":[{"status":"read"}]}}]}]})
    WhatsAppWebhook.statuses(payload).should eq(["read"])
  end
end
