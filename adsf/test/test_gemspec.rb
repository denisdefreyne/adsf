# frozen_string_literal: true

require 'helper'

class Adsf::GemspecTest < Minitest::Test
  def test_declares_webrick_runtime_dependency
    gemspec = Gem::Specification.load(File.expand_path('../adsf.gemspec', __dir__))
    runtime = gemspec.runtime_dependencies.map(&:name)

    assert_includes runtime, 'webrick'
  end
end
