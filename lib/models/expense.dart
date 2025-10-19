import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
final formatter = DateFormat.yMd();
 const uuid= Uuid();
  enum Category{food, leisure, travel, work}

const categoryIcons={
    Category.food:Icons.lunch_dining_outlined,
    Category.leisure:Icons.movie,
    Category.travel:Icons.flight_takeoff_outlined,
    Category.work:Icons.work,
};

class Expense {

  Expense({
    required this.date,
    required this.amount,
    required this.category,
    required this.title,}) :id=uuid.v4();


  final String id;
  final DateTime date;
  final double amount;
  final String title;
  final Category category;


  String get formattedDate {
    return formatter.format(date);
  }
}
  class ExpenseBucket{

    ExpenseBucket.forCategory(List<Expense> allExpenses, this.category)
        : expenses=allExpenses.where((expense)=>expense.category==category).toList();
    
    const ExpenseBucket({
      required this.category, required this.expenses});
     final Category category;
     final List<Expense>  expenses;

      double get totalExpenses{
        double sum =0;
        for( final expense in expenses)
        {
          sum +=expense.amount;
        }
         return sum;

    }







}