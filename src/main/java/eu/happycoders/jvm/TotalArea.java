package eu.happycoders.jvm;

import java.util.ArrayList;
import java.util.List;

public class TotalArea {

  private static final int ROUNDS = 10_000;
  private static final int RECTANGLES_PER_ROUND = 1_000;

  static void main() {
    long total = 0;
    for (int round = 0; round < ROUNDS; round++) {
      List<Rectangle> rectangles = createRectangles();
      total += sumOfAreas(rectangles);
    }
    System.out.println("Total area: " + total);
  }

  private static List<Rectangle> createRectangles() {
    List<Rectangle> rectangles = new ArrayList<>();
    for (int i = 0; i < RECTANGLES_PER_ROUND; i++) {
      rectangles.add(new Rectangle(i % 100 + 1, i % 50 + 1));
    }
    return rectangles;
  }

  private static long sumOfAreas(List<Rectangle> rectangles) {
    long sum = 0;
    for (Rectangle rectangle : rectangles) {
      sum += rectangle.area();
    }
    return sum;
  }
}
