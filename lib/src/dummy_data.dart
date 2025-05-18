import 'package:flutter/material.dart';
import 'package:meals/widgets/meal.dart';

import 'package:meals/widgets/category.dart';

const availableCategories = [
  Category(
    id: 'c1',
    title: 'Introduction to Programming',
    color: Colors.purple,
  ),
  Category(
    id: 'c2',
    title: 'Overview of C language',
    color: Colors.red,
  ),
  Category(
    id: 'c3',
    title: 'Basic Syntax and Data Types',
    color: Colors.orange,
  ),
  Category(
    id: 'c4',
    title: 'Operators and Expressions',
    color: Colors.amber,
  ),
  Category(
    id: 'c5',
    title: 'Input/Output Operations',
    color: Colors.blue,
  ),
  Category(
    id: 'c6',
    title: 'Control Flow',
    color: Colors.green,
  ),
  Category(
    id: 'c7',
    title: 'Functions in C',
    color: Colors.lightBlue,
  ),
  Category(
    id: 'c8',
    title: 'Arrays and Strings',
    color: Colors.lightGreen,
  ),
];

const dummyMeals = [
  Meal(
    id: 'm1',
    categories: ['c1'],
    title: 'What is Programming?',
    imageUrl:
        'https://cdn.pixabay.com/photo/2020/10/21/18/07/laptop-5673901_1280.jpg',
    theory: [
      'Programming refers to the process of creating instructions for computers to execute.',
    ],
    details: [
      'Definition of programming',
      'Role of programming in technology',
      'Basic programming tasks',
    ],
    duration: 4,
    complexity: Complexity.simple,
    videoUrl: 'lib/assets/videos/IntroProgram.mp4',
  ),
  Meal(
    id: 'm222',
    categories: ['c1'],
    title: 'Intro to CodeBlocks?',
    imageUrl:
        'https://cdn.pixabay.com/photo/2020/10/21/18/07/laptop-5673901_1280.jpg',
    theory: [
      'Installation of CodeBlocks',
    ],
    details: [],
    duration: 3,
    complexity: Complexity.simple,
    videoUrl: 'lib/assets/videos/introCodeBlocks-1.mp4',
  ),
  Meal(
    id: 'm2',
    categories: ['c2'],
    title: 'Overview of C Language',
    imageUrl:
        'https://cdn.pixabay.com/photo/2019/06/17/19/48/source-4280758_960_720.jpg',
    theory: [
      'C is a general-purpose programming language that provides low-level access to memory and simple keywords.',
    ],
    details: [],
    duration: 10,
    complexity: Complexity.simple,
    videoUrl: 'lib/assets/videos/Overview.mp4',
  ),
  // Meal(
  //   id: 'm3',
  //   categories: ['c3'],
  //   title: 'Tokens',
  //   imageUrl:
  //       'https://cdn.pixabay.com/photo/2019/06/17/19/48/source-4280758_960_720.jpg',
  //   theory: [
  //     'Tokens are the smallest building blocks of a C program.',
  //     'Data types define the type and size of data a variable can hold.',
  //   ],
  //   details: [],
  //   duration: 5,
  //   complexity: Complexity.simple,
  //   videoUrl: 'lib/assets/videos/Tokens.mp4',
  // ),
  // Meal(
  //   id: 'm311',
  //   categories: ['c3'],
  //   title: 'Variables',
  //   imageUrl:
  //       'https://cdn.pixabay.com/photo/2017/10/31/11/30/binary-2904980_960_720.jpg',
  //   theory: [
  //     'Named storage locations in memory used to hold data values. Declared with a type (e.g., int, float) and optionally initialized',
  //   ],
  //   details: [],
  //   duration: 4,
  //   complexity: Complexity.simple,
  //   videoUrl: 'lib/assets/videos/Variables.mp4',
  // ),
  // Meal(
  //   id: 'm3112',
  //   categories: ['c3'],
  //   title: 'Constants',
  //   imageUrl:
  //       'https://cdn.pixabay.com/photo/2017/10/31/11/30/binary-2904980_960_720.jpg',
  //   theory: [
  //     'ixed values that do not change during program execution. Declared using const or #define.',
  //   ],
  //   details: [],
  //   duration: 4,
  //   complexity: Complexity.simple,
  //   videoUrl: 'lib/assets/videos/constants.mp4',
  // ),
  // Meal(
  //   id: 'm3113',
  //   categories: ['c3'],
  //   title: 'Type conversion',
  //   imageUrl:
  //       'https://cdn.pixabay.com/photo/2019/06/17/19/48/source-4280758_960_720.jpg',
  //   theory: [
  //     'Changing data from one type to another. It can be implicit (automatic by the compiler) or explicit (manual using type casting).',
  //   ],
  //   details: [],
  //   duration: 5,
  //   complexity: Complexity.simple,
  //   videoUrl: 'lib/assets/videos/Typeconversion.mp4',
  // ),
  // Meal(
  //   id: 'm3114',
  //   categories: ['c3'],
  //   title: 'Data Types',
  //   imageUrl:
  //       'https://cdn.pixabay.com/photo/2019/06/17/19/48/source-4280758_960_720.jpg',
  //   theory: [
  //     'Data types define the type and size of data a variable can hold.',
  //   ],
  //   details: [],
  //   duration: 5,
  //   complexity: Complexity.simple,
  //   videoUrl: 'lib/assets/videos/Datatypes.mp4',
  // ),
  // Meal(
  //   id: 'm4',
  //   categories: ['c4'],
  //   title: 'Operators and Expressions',
  //   imageUrl:
  //       'https://cdn.pixabay.com/photo/2020/10/21/18/07/laptop-5673901_1280.jpg',
  //   theory: [
  //     'Operators are used to perform operations on variables and values.',
  //     'Expressions combine operators and operands to produce a value.',
  //   ],
  //   details: [
  //     'Arithmetic operators',
  //     'Relational and logical operators',
  //     'Expression evaluation',
  //   ],
  //   duration: 6,
  //   complexity: Complexity.simple,
  //   videoUrl: 'lib/assets/videos/Operators.mp4',
  // ),
  // Meal(
  //   id: 'm5',
  //   categories: ['c5'],
  //   title: 'Input/Output Operations',
  //   imageUrl:
  //       'https://cdn.pixabay.com/photo/2020/10/21/18/07/laptop-5673901_1280.jpg',
  //   theory: [
  //     'Input/output operations allow interaction between the user and the program.',
  //   ],
  //   details: [
  //     'printf and scanf functions',
  //     'Input/output syntax',
  //     'Common input/output errors',
  //   ],
  //   duration: 15,
  //   complexity: Complexity.simple,
  //   videoUrl: 'lib/assets/videos/InputOutput-2.mp4',
  // ),
  // Meal(
  //   id: 'm6',
  //   categories: ['c6'],
  //   title: 'If-Else Statements',
  //   imageUrl:
  //       'https://cdn.pixabay.com/photo/2020/10/21/18/07/laptop-5673901_1280.jpg',
  //   theory: [
  //     'A control structure that executes code blocks based on a condition.',
  //   ],
  //   details: [
  //     'if-else statements',
  //   ],
  //   duration: 5,
  //   complexity: Complexity.challenging,
  //   videoUrl: 'lib/assets/videos/ifelse.mp4',
  // ),
  // Meal(
  //   id: 'm61',
  //   categories: ['c6'],
  //   title: 'Switch-Case Statements',
  //   imageUrl:
  //       'https://cdn.pixabay.com/photo/2020/10/21/18/07/laptop-5673901_1280.jpg',
  //   theory: [
  //     'A control structure that selects a code block to execute based on matching a value with case labels.',
  //   ],
  //   details: [
  //     'switch cases',
  //   ],
  //   duration: 4,
  //   complexity: Complexity.challenging,
  //   videoUrl: 'lib/assets/videos/SwitchCase-4.mp4',
  // ),
  // Meal(
  //   id: 'm62',
  //   categories: ['c6'],
  //   title: 'While Loop',
  //   imageUrl:
  //       'https://cdn.pixabay.com/photo/2020/10/21/18/07/laptop-5673901_1280.jpg',
  //   theory: [
  //     'While Loop in C: Executes a block of code repeatedly as long as the specified condition is true.',
  //   ],
  //   details: [
  //     'Loops (for, while, do-while)',
  //   ],
  //   duration: 2,
  //   complexity: Complexity.challenging,
  //   videoUrl: 'lib/assets/videos/While.mp4',
  // ),
  // Meal(
  //   id: 'm63',
  //   categories: ['c6'],
  //   title: 'For Loop',
  //   imageUrl:
  //       'https://cdn.pixabay.com/photo/2020/10/21/18/07/laptop-5673901_1280.jpg',
  //   theory: [
  //     'For Loop in C: A loop that iterates a specific number of times, controlled by initialization, condition, and increment/decrement.',
  //   ],
  //   details: [
  //     'Loops (for, while, do-while)',
  //   ],
  //   duration: 24,
  //   complexity: Complexity.challenging,
  //   videoUrl: 'lib/assets/videos/for.mp4',
  // ),
  // Meal(
  //   id: 'm7',
  //   categories: ['c7'],
  //   title: 'Functions in C',
  //   imageUrl:
  //       'https://cdn.pixabay.com/photo/2020/10/21/18/07/laptop-5673901_1280.jpg',
  //   theory: [
  //     'Functions are reusable blocks of code that perform specific tasks.',
  //   ],
  //   details: [
  //     'Function syntax',
  //     'Function declarations and definitions',
  //     'Return values and parameters',
  //   ],
  //   duration: 2,
  //   complexity: Complexity.simple,
  //   videoUrl: 'lib/assets/videos/funCal.mp4',
  // ),
  // Meal(
  //   id: 'm8',
  //   categories: ['c8'],
  //   title: 'Arrays and Strings',
  //   imageUrl:
  //       'https://cdn.pixabay.com/photo/2020/10/21/18/07/laptop-5673901_1280.jpg',
  //   theory: [
  //     'Arrays store collections of data of the same type.',
  //     'Strings are arrays of characters terminated by a null character.',
  //   ],
  //   details: [
  //     'Array declarations and initializations',
  //   ],
  //   duration: 8,
  //   complexity: Complexity.challenging,
  //   videoUrl: 'lib/assets/videos/Array.mp4',
  // ),
];
