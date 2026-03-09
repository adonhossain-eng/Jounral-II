class User < ApplicationRecord
  has_one :member, dependent: :destroy
  delegate :name, to: :member, allow_nil: true
  after_create :create_associated_member
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :omniauthable, omniauth_providers: [:google_oauth2]

  def self.from_omniauth(access_token)
    user = User.where(provider: access_token.provider, uid: access_token.uid).first_or_initialize 
    
    if user.new_record?
      legacy = User.find_by(email: access_token.info.email)
      if legacy.present?
        user = legacy
      else
        user.email = access_token.info.email
        user.password = Devise.friendly_token[0,20]
      end
    end
    user.provider = access_token.provider
    user.uid = access_token.uid
    user.save! if user.changed? || user.new_record?
    user
  end

  def create_associated_member
    return if self.member.present?

    old = Member.find_by(email: self.email)
    if old.present?
      old.update(user: self)
      return
    end

    Member.create!(
      user: self,
      email: self.email,
      name: self.email.split('@').first.titleize,
      level: Level.find_by(name: "L1")
    )
  end
end
