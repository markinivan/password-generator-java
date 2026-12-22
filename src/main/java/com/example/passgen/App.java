package com.example.passgen;

public class App {
    public static void main(String[] args) {
        int len = args.length > 0 ? Integer.parseInt(args[0]) : 16;
        System.out.println(new PasswordGenerator().generate(len, true, true, true));
    }
}