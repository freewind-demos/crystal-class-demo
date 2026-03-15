# Crystal 类演示

class Person
  # 初始化方法（构造函数）
  def initialize(@name : String, @age : Int32)
  end

  # 属性（getter）
  getter name
  getter age

  # 方法
  def introduce
    "I am #{@name}, #{@age} years old"
  end

  # 类方法
  def self.create(name, age)
    new(name, age)
  end

  def self.create_student(name, age, grade)
    new(name, age, grade)
  end
end

# 继承
class Student < Person
  @grade : String

  def initialize(name, age, grade : String)
    super(name, age)
    @grade = grade
  end

  getter grade

  def introduce
    "#{super}, and I am in grade #{@grade}"
  end
end

# 主程序
person = Person.new("Alice", 25)
puts person.introduce

student = Student.new("Bob", 20, "A")
puts student.introduce

# 类方法
student2 = Student.create_student("Carol", 22, "B")
puts student2.name
