require_relative '../lib/player'

describe Player do
  let(:player) { Player.new('name', 'marker') }

  describe '#initialize' do
    it 'initializes with a name and marker' do
      expect(player.name).to eq('name')
      expect(player.marker).to eq('marker')
    end
  end
end
