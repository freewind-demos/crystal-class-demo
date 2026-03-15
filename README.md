# Crystal 类演示

## 简介

展示 Crystal 的面向对象编程，包括类、继承、初始化等。

## 启动和使用

```bash
crystal class_demo.cr
```

## 教程

### 类定义

```crystal
class Person
  def initialize(@name : String, @age : Int32)
  end

  getter name
end
```

### 继承

```crystal
class Student < Person
end
```
