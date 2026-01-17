class Address
  attr_reader :id, :street, :streetName, :buildingNumber, :city, :zipcode, :country, :country_code, :latitude, :longitude

  def initialize(data)
    @id = data['id']
    @street = data['street']
    @streetName = data['streetName']
    @buildingNumber = data['buildingNumber']
    @city = data['city']
    @zipcode = data['zipcode']
    @country = data['country']
    @country_code = data['country_code']
    @latitude = data['latitude']
    @longitude = data['longitude']
  end

  def valid?
    !@id.nil? && !@street.nil? && !@city.nil?
  end
end

class Contact
  attr_reader :id, :firstname, :lastname, :email, :phone, :birthday, :gender, :website, :image, :address

  def initialize(data)
    @id = data['id']
    @firstname = data['firstname']
    @lastname = data['lastname']
    @email = data['email']
    @phone = data['phone']
    @birthday = data['birthday']
    @gender = data['gender']
    @website = data['website']
    @image = data['image']
    @address = data['address'] ? Address.new(data['address']) : nil
  end

  def valid?
    !@id.nil? && !@firstname.nil? && (@address.nil? || @address.valid?)
  end
end

class Company
  attr_reader :id, :name, :email, :vat, :phone, :country, :addresses, :website, :image, :contact

  def initialize(data)
    @id = data['id']
    @name = data['name']
    @email = data['email']
    @vat = data['vat']
    @phone = data['phone']
    @country = data['country']
    @addresses = data['addresses']&.map { |a| Address.new(a) } || []
    @website = data['website']
    @image = data['image']
    @contact = data['contact'] ? Contact.new(data['contact']) : nil
  end

  def valid?
    !@id.nil? && !@name.nil? && addresses.all?(&:valid?) && (contact.nil? || contact.valid?)
  end
end
