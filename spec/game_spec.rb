# frozen_string_literal: true

require_relative '../lib/game'
describe Game do
  let(:game) { described_class.new }

  describe '#initialize' do
    it 'initializes the game correctly' do # rubocop:disable RSpec/MultipleExpectations,RSpec/ExampleLength
      expect(game.player1).to be_a(Player)
      expect(game.player1.name).to eq('Player 1')
      expect(game.player1.marker).to eq('X')

      expect(game.player2).to be_a(Player)
      expect(game.player2.name).to eq('Player 2')
      expect(game.player2.marker).to eq('O')

      expect(game.board).to be_a(Board)
      expect(game.current_player).to eq(game.player1)
    end
  end

  describe '#switch_player' do
    it 'switches from player1 to player2' do
      game.switch_player

      expect(game.current_player).to eq(game.player2)
    end

    it 'switches from player2 to player1' do
      game.switch_player
      game.switch_player

      expect(game.current_player).to eq(game.player1)
    end
  end

  describe '#win_condition_met?' do
    it 'returns true when the current player completes a row' do
      # Simulate a winning condition for player1 (X)
      game.board.update_cell(0, 'X')
      game.board.update_cell(1, 'X')
      game.board.update_cell(2, 'X')

      expect(game.win_condition_met?).to be(true)
    end

    it 'returns true when the current player completes a column' do
      game.board.update_cell(0, 'X')
      game.board.update_cell(3, 'X')
      game.board.update_cell(6, 'X')

      expect(game.win_condition_met?).to be(true)
    end

    it 'returns true when the current player completes a diagonal' do
      game.board.update_cell(0, 'X')
      game.board.update_cell(4, 'X')
      game.board.update_cell(8, 'X')

      expect(game.win_condition_met?).to be(true)
    end

    it 'returns false when the current player has not completed a winning combination' do
      # No winning condition
      game.board.update_cell(0, 'X')
      game.board.update_cell(1, 'O')
      game.board.update_cell(2, 'X')

      expect(game.win_condition_met?).to be(false)
    end
  end

  describe '#draw?' do
    it 'returns true when the board is full and no player has won' do
      # Arrange
      allow(game).to receive(:win_condition_met?).and_return(false)
      allow(game.board).to receive(:grid_full?).and_return(true)
      # Act and Assert
      expect(game.draw?).to be(true)
    end
  end

  describe '#fetch_player_input' do
    it 'returns the correct index for a valid move' do
      allow(game).to receive(:gets).and_return("5\n")
      allow(game.current_player).to receive(:player_move)
      allow(game.board).to receive(:valid_move?).with(4).and_return(true)

      expect(game.fetch_player_input).to eq(4)
    end
  end
end
