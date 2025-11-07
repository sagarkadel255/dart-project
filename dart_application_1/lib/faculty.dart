class Faculty {
  final String fname;
  final String lname;
  final String department;

  Faculty({
    required this.fname,
    required this.lname,
    required this.department,
  });

  String getFullName() {
    return '$fname $lname';
  }

  double calculateAnnualSalary() {
    return 0;
  }
}


class FullTimeFaculty extends Faculty {
  final double salary; 

  FullTimeFaculty({
    required super.fname,
    required super.lname,
    required super.department,
    required this.salary,
  });

  @override
  double calculateAnnualSalary() {
    return salary * 12;
  }
}

void main() {
  FullTimeFaculty faculty = FullTimeFaculty(
    fname: 'John',
    lname: 'Doe',
    department: 'department',
    salary: 5000,
  );

  print('Faculty Name: ${faculty.getFullName()}');
  print('Department: ${faculty.department}');
  print('Annual Salary: \$${faculty.calculateAnnualSalary()}');
}
