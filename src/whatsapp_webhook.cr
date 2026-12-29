require "json"

# Small helpers for reading WhatsApp Cloud API webhook payloads.
module WhatsAppWebhook
  VERSION = "0.1.0"

  # Returns the bodies of incoming text messages, in payload order.
  def self.text_bodies(payload : String) : Array(String)
    root = JSON.parse(payload)
    bodies = [] of String
    entries = root["entry"]?.try(&.as_a?) || return bodies
    entries.each do |entry|
      changes = entry["changes"]?.try(&.as_a?) || next
      changes.each do |change|
        messages = change.dig?("value", "messages").try(&.as_a?) || next
        messages.each do |message|
          body = message.dig?("text", "body").try(&.as_s?)
          bodies << body if body
        end
      end
    end
    bodies
  end

  # Returns delivery status strings, in payload order.
  def self.statuses(payload : String) : Array(String)
    root = JSON.parse(payload)
    result = [] of String
    entries = root["entry"]?.try(&.as_a?) || return result
    entries.each do |entry|
      changes = entry["changes"]?.try(&.as_a?) || next
      changes.each do |change|
        statuses = change.dig?("value", "statuses").try(&.as_a?) || next
        statuses.each do |status|
          value = status["status"]?.try(&.as_s?)
          result << value if value
        end
      end
    end
    result
  end
end
