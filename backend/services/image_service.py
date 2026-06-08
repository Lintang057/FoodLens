from PIL import Image

def load_image(file):
    """
    Membuka file gambar yang diupload
    """
    image = Image.open(file)
    return image


def resize_image(image, size=(800, 800)):
    """
    Resize gambar agar lebih ringan
    """
    image.thumbnail(size)
    return image