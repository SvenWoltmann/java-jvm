package eu.happycoders.jvm;

public record Rectangle(int width, int height) {

  public int area() {
    return width * height;
  }
}
