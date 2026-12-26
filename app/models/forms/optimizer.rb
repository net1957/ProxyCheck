# frozen_string_literal: true

require 'ipaddr'

module Forms
  # Optimize scripts
  class Optimizer
    include ActiveModel::Model

    attr_accessor :name
    attr_reader :result

    validates :name, presence: true, unless: :proxies_fixed?
    validates :name, inclusion: { in: ProxyList.entries.map(&:value) }, if: :proxies_fixed?
    validate :script_valid?, if: -> { errors.empty? }
    validate :optimize, if: -> { errors.empty? }

    # Set @return to compressed script
    # @return [String] compressed script
    def optimize
      opts = { output: { beautify: false }, mangle: true, harmony: true }
      @result = ProxyPacRb::ProxyPacCompressor.new(options: opts).compress(script)
    rescue StandardError, Terser::Error => e
      errors.add(:name, "Script invalid: #{e.message}")
    end

    private

    # @return [ProxyPacRb::ProxyPacxxx]
    # memoize it
    def script
      @script ||= JsParser.new.call(name:)
    end

    # validate the script
    def script_valid?
      return true if parser.valid?

      msg = parser.type == :null ? 'URL or script is not valid' : parser.message
      errors.add(:name, msg)
    end

    def proxies_fixed?
      ProxyList.entries.any?
    end
  end
end
