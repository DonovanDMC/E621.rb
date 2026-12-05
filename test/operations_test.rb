# frozen_string_literal: true

require_relative("test_helper")

# The modules call e621_openapi's operations by name, so a renamed or removed operation is only caught here.
class OperationsTest < Minitest::Test
  LIB = File.expand_path("../lib/e621", __dir__)

  def test_every_called_operation_exists
    operations = E621OpenAPI::Operations.instance_methods
    calls = Dir["#{LIB}/modules/*.rb"].flat_map { |file| File.read(file).scan(/client\)?\.(\w+)/).flatten.map { [File.basename(file), it] } }
    refute_empty(calls)
    missing = calls.reject { |_, operation| operations.include?(operation.to_sym) }
    assert_empty(missing, "operations that don't exist in e621_openapi #{E621OpenAPI::VERSION}")
  end

  def test_every_model_method_exists
    e621 = E621.new
    calls = Dir["#{LIB}/models/*.rb"].flat_map { |file| File.read(file).scan(/e621\.(\w+)\.(\w+)/).map { |mod, method| [File.basename(file), mod, method] } }
    refute_empty(calls)
    missing = calls.reject { |_, mod, method| e621.respond_to?(mod) && e621.public_send(mod).respond_to?(method) }
    assert_empty(missing)
  end

  def test_every_schema_exists
    types = File.read(File.join(Gem.loaded_specs.fetch("e621_openapi").full_gem_path, "sig/e621_openapi/types.rbs"))
    Zeitwerk::Loader.eager_load_all
    models = E621::Models.constants.map { E621::Models.const_get(it) }.select { it.is_a?(Class) && it < E621::Models::Base }
    missing = models.filter_map(&:schema).uniq.reject do |schema|
      name = schema.gsub("OAuth", "Oauth").gsub(/([A-Z]+)([A-Z][a-z])/, '\1_\2').gsub(/([a-z\d])([A-Z])/, '\1_\2').downcase
      types.include?("type #{name} =")
    end
    assert_empty(missing)
  end
end
