import "faculty.dart";
class PartTimeFaculty extends Faculty {
  final double hourlyRate;
  final int hoursWorked;

  PartTimeFaculty({
    required super.fname,
    required super.lname,
    required super.department,
    required this.hourlyRate,
    required this.hoursWorked,
  });

  @override
  double calculateAnnualSalary() {
    return hourlyRate * hoursWorked * 12; // Assuming hours worked per month
  }
}