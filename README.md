# Java Virtual Machine (JVM)

[![Build](https://github.com/SvenWoltmann/java-jvm/actions/workflows/build.yml/badge.svg)](https://github.com/SvenWoltmann/java-jvm/actions/workflows/build.yml)
[![Maintainability Rating](https://sonarcloud.io/api/project_badges/measure?project=SvenWoltmann_java-jvm&metric=sqale_rating)](https://sonarcloud.io/dashboard?id=SvenWoltmann_java-jvm)
[![Reliability Rating](https://sonarcloud.io/api/project_badges/measure?project=SvenWoltmann_java-jvm&metric=reliability_rating)](https://sonarcloud.io/dashboard?id=SvenWoltmann_java-jvm)
[![Security Rating](https://sonarcloud.io/api/project_badges/measure?project=SvenWoltmann_java-jvm&metric=security_rating)](https://sonarcloud.io/dashboard?id=SvenWoltmann_java-jvm)

The example program of the HappyCoders.eu article "JVM (Java Virtual Machine)" ([English](https://www.happycoders.eu/java/java-virtual-machine/), [German](https://www.happycoders.eu/de/java/java-virtual-machine/)).

The program sums up the areas of ten million rectangles. It does three things the JVM then shows in its logs: it calls a small method often enough for the JIT compiler to compile it twice, it allocates short-lived objects for the garbage collector, and it prints a result. The article runs it with one more JVM option per section and reads what the JVM prints.

## Running the example

The example uses `main()` without arguments, so it needs Java 25 or newer. Build once with `mvn compile`, then run it from the repository root:

```
java -cp target/classes eu.happycoders.jvm.TotalArea
```

The JVM options the article adds:

```
java -Xlog:class+load      -cp target/classes eu.happycoders.jvm.TotalArea
java -XX:+PrintCompilation -cp target/classes eu.happycoders.jvm.TotalArea
java -Xlog:gc              -cp target/classes eu.happycoders.jvm.TotalArea
```

and the bytecode of the method the article reads:

```
javap -c -cp target/classes eu.happycoders.jvm.Rectangle
```

## Classes

* `TotalArea` – the main class; in 10,000 rounds it creates a list of 1,000 rectangles and adds up their areas
* `Rectangle` – a record with the method `area()`, whose six bytecode instructions the article reads one by one

## Results

`results/jdk27/` holds the unchanged output of every command the article quotes, one file per command, recorded on JDK 27 (build 27+35) on an Apple M5 Pro. Each file starts with the command line. `record-outputs.sh` records them again, for example on another JDK:

```
./record-outputs.sh jdk28
```

`results/jdk21/unsupported-class-version.txt` is the one exception: what a Java 21 JVM (21.0.2) prints when it starts the classes compiled for Java 25.


<!-- happycoders-resources:start -->
<!-- Generated from happycoders-website-astro/data/github-readme by scripts/content/sync-github-readmes.mjs. Edit there, not here. -->

## <br>Additional Resources

### <br>Java Versions PDF Cheat Sheet

**Stay up-to-date** with the latest Java features with this **free** [PDF Cheat Sheet](https://www.happycoders.eu/java-versions/)!

[<img src="/img/java-versions-cheat-sheet-mockup.png" alt="Java Versions PDF Cheat Sheet Mockup" width="468">](https://www.happycoders.eu/java-versions/)

* Avoid lengthy research with this **concise overview of all Java versions from Java 10 to Java 27**.
* **Discover the innovative features** of each new Java version, summarized on a single page.
* **Impress your team** with your up-to-date knowledge of the latest Java version.

👉 [Download the free Java Versions PDF](https://www.happycoders.eu/java-versions/)<br>

_(Hier geht's zur deutschen Version &rarr; [Java-Versionen PDF](https://www.happycoders.eu/de/java-versionen/))_


### <br>The Big O Cheat Sheet

With this **free** [1-page PDF cheat sheet](https://www.happycoders.eu/big-o-cheat-sheet/), you'll always have the **7 most important complexity classes** at a glance.

[<img src="/img/big-o-cheat-sheet-mockup.png" alt="Big O PDF Cheat Sheet Mockup" width="304">](https://www.happycoders.eu/big-o-cheat-sheet/)

* **Always choose the most efficient data structures** and thus increase the performance of your applications.
* **Be prepared for technical interviews** and confidently present your algorithm knowledge.
* **Become a sought-after problem solver** and be known for systematically tackling complex problems.

👉 [Download the free Big O Cheat Sheet](https://www.happycoders.eu/big-o-cheat-sheet/)<br>

_(Hier geht's zur deutschen Version &rarr; [O-Notation Cheat Sheet](https://www.happycoders.eu/de/o-notation-cheat-sheet/))_


### <br>HappyCoders Newsletter
👉 Want to stay on top of modern Java?
Sign up for the [HappyCoders newsletter](https://www.happycoders.eu/newsletter/) – Modern Java: new versions & features, performance, and JVM insights – once a month.

_(Hier geht's zur deutschen Version &rarr; [HappyCoders-Newsletter deutsch](https://www.happycoders.eu/de/newsletter/))_


### <br>🇩🇪 An alle Java-Entwickler:innen, die durch fundierte Kenntnisse über Datenstrukturen besseren Code schreiben wollen

Trage dich jetzt unverbindlich auf die [Warteliste](https://www.happycoders.eu/de/mastering-data-structures-warteliste/) von „Mastering Data Structures in Java“ ein, und erhalte das beste Angebot!

[<img src="/img/mastering-data-structures-product-mockup.png" alt="Mastering Data Structures Mockup" width="640">](https://www.happycoders.eu/de/mastering-data-structures-warteliste/)

👉 [Zur Warteliste](https://www.happycoders.eu/de/mastering-data-structures-warteliste/)
<!-- happycoders-resources:end -->
