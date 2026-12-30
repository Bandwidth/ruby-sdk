# Unit tests for Bandwidth::SubmissionStatusEnum
describe Bandwidth::SubmissionStatusEnum do
  describe 'constants' do
    it 'defines PENDING' do
      expect(Bandwidth::SubmissionStatusEnum::PENDING).to eq('PENDING')
    end

    it 'defines APPROVED' do
      expect(Bandwidth::SubmissionStatusEnum::APPROVED).to eq('APPROVED')
    end

    it 'defines REJECTED' do
      expect(Bandwidth::SubmissionStatusEnum::REJECTED).to eq('REJECTED')
    end

    it 'defines BW_VETTING_SUCCESS' do
      expect(Bandwidth::SubmissionStatusEnum::BW_VETTING_SUCCESS).to eq('BW_VETTING_SUCCESS')
    end

    it 'defines PARTNER_REVIEW' do
      expect(Bandwidth::SubmissionStatusEnum::PARTNER_REVIEW).to eq('PARTNER_REVIEW')
    end
  end

  describe '.all_vars' do
    it 'returns every valid enum value' do
      expect(Bandwidth::SubmissionStatusEnum.all_vars).to eq([
        'PENDING',
        'APPROVED',
        'REJECTED',
        'BW_VETTING_SUCCESS',
        'PARTNER_REVIEW'
      ])
    end
  end

  describe '.build_from_hash' do
    it 'returns the value when it matches a valid enum value' do
      expect(Bandwidth::SubmissionStatusEnum.build_from_hash('PENDING')).to eq('PENDING')
      expect(Bandwidth::SubmissionStatusEnum.build_from_hash('APPROVED')).to eq('APPROVED')
      expect(Bandwidth::SubmissionStatusEnum.build_from_hash('REJECTED')).to eq('REJECTED')
      expect(Bandwidth::SubmissionStatusEnum.build_from_hash('BW_VETTING_SUCCESS')).to eq('BW_VETTING_SUCCESS')
      expect(Bandwidth::SubmissionStatusEnum.build_from_hash('PARTNER_REVIEW')).to eq('PARTNER_REVIEW')
    end

    it 'raises an error for an invalid enum value' do
      expect {
        Bandwidth::SubmissionStatusEnum.build_from_hash('invalid')
      }.to raise_error(RuntimeError)
    end
  end
end
