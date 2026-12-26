# frozen_string_literal: true

# Patch ProxyPacLoader to suppress File loader
module ProxyPacPatch
  def initialize(*)
    super
    @loaders.delete_if { |x| x.is_a?(ProxyPacRb::ProxyPacFileLoader)}
  end
end

ProxyPacRb::ProxyPacLoader.prepend(ProxyPacPatch)
