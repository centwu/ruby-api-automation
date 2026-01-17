class ProductImage
  attr_reader :title, :description, :url

  def initialize(data)
    @title = data['title']
    @description = data['description']
    @url = data['url']
  end

  def valid?
    !@title.nil? && !@url.nil?
  end
end

class Product
  attr_reader :id, :name, :description, :ean, :upc, :image,
              :images, :net_price, :taxes, :price, :categories, :tags

  def initialize(data)
    @id = data['id']
    @name = data['name']
    @description = data['description']
    @ean = data['ean']
    @upc = data['upc']
    @image = data['image']
    @images = data['images']&.map { |img| ProductImage.new(img) } || []
    @net_price = data['net_price']
    @taxes = data['taxes']
    @price = data['price']
    @categories = data['categories'] || []
    @tags = data['tags'] || []
  end

  def valid?
    !@id.nil? && !@name.nil? && !@price.nil? && images.all?(&:valid?)
  end
end
