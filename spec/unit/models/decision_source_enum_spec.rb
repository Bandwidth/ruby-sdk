# Unit tests for Bandwidth::DecisionSourceEnum
describe Bandwidth::DecisionSourceEnum do
  describe 'constants' do
    it 'defines BANDWIDTH' do
      expect(Bandwidth::DecisionSourceEnum::BANDWIDTH).to eq('BANDWIDTH')
    end

    it 'defines PARTNER' do
      expect(Bandwidth::DecisionSourceEnum::PARTNER).to eq('PARTNER')
    end
  end

  describe '.all_vars' do
    it 'returns every valid enum value' do
      expect(Bandwidth::DecisionSourceEnum.all_vars).to eq([
        'BANDWIDTH',
        'PARTNER'
      ])
    end
  end

  describe '.build_from_hash' do
    it 'returns the value when it matches a valid enum value' do
      expect(Bandwidth::DecisionSourceEnum.build_from_hash('BANDWIDTH')).to eq('BANDWIDTH')
      expect(Bandwidth::DecisionSourceEnum.build_from_hash('PARTNER')).to eq('PARTNER')
    end

    it 'raises an error for an invalid enum value' do
      expect {
        Bandwidth::DecisionSourceEnum.build_from_hash('invalid')
      }.to raise_error(RuntimeError)
    end
  end
end
