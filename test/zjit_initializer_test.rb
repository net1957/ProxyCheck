# frozen_string_literal: true

require 'minitest/autorun'

class ZjitInitializerTest < Minitest::Test
  def test_enables_zjit_when_available
    if defined?(RubyVM::ZJIT)
      load_initializer
      assert RubyVM::ZJIT.enabled?
    else
      zjit = Module.new do
        class << self
          attr_reader :enabled

          def enable
            @enabled = true
          end
        end
      end

      RubyVM.const_set(:ZJIT, zjit)
      load_initializer
      assert zjit.enabled
    end
  ensure
    RubyVM.send(:remove_const, :ZJIT) if zjit
  end

  def test_loads_when_zjit_is_unavailable
    skip if defined?(RubyVM::ZJIT)

    load_initializer
    assert_nil defined?(RubyVM::ZJIT)
  end

  private

  def load_initializer
    load File.expand_path('../config/initializers/zjit.rb', __dir__)
  end
end