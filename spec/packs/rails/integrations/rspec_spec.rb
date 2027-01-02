# typed: false
# frozen_string_literal: true

RSpec.describe Packs::Rails::Integrations::RSpec do
  let(:configuration) { RSpec::Core::Configuration.new }

  before do
    ["packs/user", "packs/user/nested", "packs/user_notifications"].each do |pack_name|
      write_pack(pack_name)
      write_file("#{pack_name}/spec/example_spec.rb")
    end

    allow(RSpec).to receive(:configuration).and_return(configuration)
  end

  it "runs the specs of a pack and its nested packs, but not of packs that only share its name as a prefix" do
    configuration.files_or_directories_to_run = ["packs/user"]

    described_class.new

    expect(configuration.instance_variable_get(:@files_or_directories_to_run))
      .to contain_exactly("packs/user/spec", "packs/user/nested/spec")
  end
end
