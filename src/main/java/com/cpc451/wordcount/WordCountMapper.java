package com.cpc451.wordcount;

import java.io.IOException;
import java.util.Locale;

import org.apache.hadoop.io.IntWritable;
import org.apache.hadoop.io.LongWritable;
import org.apache.hadoop.io.Text;
import org.apache.hadoop.mapreduce.Mapper;

public class WordCountMapper extends Mapper<LongWritable, Text, Text, IntWritable> {
    private static final IntWritable ONE = new IntWritable(1);
    private final Text outputWord = new Text();

    @Override
    protected void map(LongWritable key, Text value, Context context)
            throws IOException, InterruptedException {
        String normalizedLine = value.toString()
                .toLowerCase(Locale.ROOT)
                .replaceAll("[^a-z0-9]+", " ");

        for (String word : normalizedLine.split("\\s+")) {
            if (!word.isEmpty()) {
                outputWord.set(word);
                context.write(outputWord, ONE);
            }
        }
    }
}
