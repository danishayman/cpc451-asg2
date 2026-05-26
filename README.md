# CPC451 Assignment 2: Hadoop Word Count

This project implements a basic Hadoop MapReduce word count program in Java.

## Files

- `src/main/java/com/cpc451/wordcount/WordCountMapper.java` tokenizes and emits `(word, 1)`.
- `src/main/java/com/cpc451/wordcount/WordCountReducer.java` sums each word count.
- `src/main/java/com/cpc451/wordcount/WordCountDriver.java` configures and runs the MapReduce job.
- `input/sample.txt` is the sample dataset.

## Build

Open Command Prompt, then go to this project folder:

```bat
cd /d "C:\Users\danis\OneDrive\Documents\YEAR 4\CPC451\cpc451-asg2"
```

Build the project:

```bat
.\mvnw clean package
```

The first run downloads Maven into `.mvn/` if it is not already available.
On Windows, the wrapper also downloads the local Hadoop helper files required by Hadoop local mode.

## Run

Delete any previous output folder first because Hadoop requires the output path to not exist:

```bat
if exist output rmdir /s /q output
```

Run the word count job:

```bat
.\mvnw exec:java "-Dexec.args=input/sample.txt output"
```

Expected important counts include:

```text
hadoop  4
data    4
hello   2
mapreduce   2
words   2
```

Open this file to view the result:

```text
output\part-r-00000
```

## All Commands Together

You can also copy and run everything as one block:

```bat
cd /d "C:\Users\danis\OneDrive\Documents\YEAR 4\CPC451\cpc451-asg2"
.\mvnw clean package
if exist output rmdir /s /q output
.\mvnw exec:java "-Dexec.args=input/sample.txt output"
```

After the job finishes, open `output\part-r-00000` to view the word count result.

## Missing Arguments Check

Running without input and output arguments should print:

```text
Usage: WordCountDriver <input path> <output path>
```

## Java Note

Hadoop commonly works best with Java 8, 11, or 17. This project compiles source code for Java 8 compatibility, but if your installed Java 23 causes Hadoop runtime issues, install Java 11 or Java 17 and point `JAVA_HOME` to that version before running the job.
The wrapper sets Java's `-Djava.security.manager=allow` compatibility option automatically for newer Java versions.
