# frozen_string_literal: true

require_relative '../lib/board'

describe Board do
  let(:board) { described_class.new }

  describe '#initialize' do
    it 'initializes the board with cells numbered 1 through 9' do
      expect(board.grid).to eq(%w[1 2 3 4 5 6 7 8 9])
    end
  end

  describe '#valid_move?' do
    it 'returns true when the selected cell is empty' do
      expect(board.valid_move?(0)).to be(true)
    end

    it 'returns false when the selected cell is already occupied' do
      board.update_cell(0, 'X')
      expect(board.valid_move?(0)).to be(false)
    end
  end

  describe '#update_cell' do
    it 'updates the cell with the X marker' do
      board.update_cell(0, 'X')
      expect(board.grid[0]).to eq('X')
    end

    it 'updates the cell with the O marker' do
      board.update_cell(4, 'O')
      expect(board.grid[4]).to eq('O')
    end

    it 'updates only the specified cell' do # rubocop:disable RSpec/MultipleExpectations
      board.update_cell(5, 'O')

      expect(board.grid[5]).to eq('O')
      expect(board.grid[0]).to eq('1')
      expect(board.grid[8]).to eq('9')
    end
  end

  describe '#grid_full?' do
    it 'returns true when the grid is full' do
      9.times do |i|
        board.update_cell(i, 'X')
      end

      expect(board.grid_full?).to be(true)
    end

    it 'returns false when the grid is not full' do
      8.times do |i|
        board.update_cell(i, 'X')
      end

      expect(board.grid_full?).to be(false)
    end
  end
end
