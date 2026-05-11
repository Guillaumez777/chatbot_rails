# frozen_string_literal: true

require "net/http"
require "json"
require "uri"

class OpenaiChatService
  ENDPOINT = URI("https://api.openai.com/v1/chat/completions")

  # messages: array of hashes with "role" => "user"|"assistant"|"system", "content" => String
  def self.reply(messages)
    new.reply(messages)
  end

  def reply(messages)
    api_key = ENV["OPENAI_API_KEY"]
    if api_key.blank?
      return "Configure la variable d'environnement OPENAI_API_KEY (clé sur https://platform.openai.com/api-keys)."
    end

    model = ENV.fetch("OPENAI_MODEL", "gpt-4o-mini")
    system_prompt = ENV["OPENAI_SYSTEM_PROMPT"].presence ||
      "Tu es un assistant utile. Réponds en français sauf si l'utilisateur demande une autre langue."

    payload_messages = [{ "role" => "system", "content" => system_prompt }] +
      messages.map { |m| { "role" => m["role"], "content" => m["content"].to_s } }

    body = {
      model: model,
      messages: payload_messages
    }

    http = Net::HTTP.new(ENDPOINT.host, ENDPOINT.port)
    http.use_ssl = true
    http.open_timeout = 15
    http.read_timeout = 120

    req = Net::HTTP::Post.new(ENDPOINT)
    req["Authorization"] = "Bearer #{api_key}"
    req["Content-Type"] = "application/json"
    req.body = JSON.generate(body)

    res = http.request(req)

    if res.code == "200"
      data = JSON.parse(res.body)
      text = data.dig("choices", 0, "message", "content").to_s.strip
      text.presence || "Réponse vide de l'API."
    else
      Rails.logger.error("OpenAI HTTP #{res.code}: #{res.body}")
      err = JSON.parse(res.body)
      err_msg = err["error"].is_a?(Hash) ? err["error"]["message"] : res.body
      "(Erreur OpenAI : #{err_msg})"
    end
  rescue JSON::ParserError => e
    Rails.logger.error(e)
    "(Réponse OpenAI illisible. Vérifie ta clé API et le modèle OPENAI_MODEL.)"
  rescue StandardError => e
    Rails.logger.error(e)
    "(Erreur : #{e.message})"
  end
end
