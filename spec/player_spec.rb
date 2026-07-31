# frozen_string_literal: true

require_relative '../lib/player'

describe Player do
  let(:player) { described_class.new('name', 'marker') }

  describe '#initialize' do
    it 'initializes with a name and marker' do
      expect(player.name).to eq('name')
      expect(player.marker).to eq('marker')
    end
  end
end
