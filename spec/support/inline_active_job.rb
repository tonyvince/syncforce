RSpec.configure do |config|
  config.around(:each, type: :request) do |example|
    original_queue_adapter = ActiveJob::Base.queue_adapter
    descendants = ActiveJob::Base.descendants + [ ActiveJob::Base ]
    # Restore each class's own test adapter afterwards (usually none) so later specs keep the real one.
    original_test_adapters = descendants.to_h { |klass| [ klass, klass._test_adapter ] }

    ActiveJob::Base.queue_adapter = :inline
    descendants.each(&:disable_test_adapter)
    example.run
    original_test_adapters.each { |klass, adapter| klass._test_adapter = adapter }
    ActiveJob::Base.queue_adapter = original_queue_adapter
  end
end
