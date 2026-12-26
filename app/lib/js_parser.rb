# frozen_string_literal: true

# parse a script
class JsParser
  # @return [ProxyPacRb::ProxyPacxxx]
  # use name accessor (script or script url)
  # use ip accessor as string
  def call(name:, ip: nil)
    env = ip.blank? ? ProxyPacRb::Environment.new : ProxyPacRb::Environment.new(client_ip: ip)
    ProxyPacRb::Parser.new(environment: env).parse(name)
  end
end
