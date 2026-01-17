class User
  attr_reader :id, :uuid, :firstname, :lastname, :username, :password,
              :email, :ip, :macAddress, :website, :image, :gender

  def initialize(data)
    @id = data['id']
    @uuid = data['uuid']
    @firstname = data['firstname']
    @lastname = data['lastname']
    @username = data['username']
    @password = data['password']
    @email = data['email']
    @ip = data['ip']
    @macAddress = data['macAddress']
    @website = data['website']
    @image = data['image']
    @gender = data['gender']
  end

  def valid?
    !@id.nil? && !@firstname.nil? && !@lastname.nil? && !@email.nil?
  end
end
