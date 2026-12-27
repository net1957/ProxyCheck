# frozen_string_literal: true

# enable zjit if available
RubyVM::ZJIT.enable if defined?(RubyVM::ZJIT)
