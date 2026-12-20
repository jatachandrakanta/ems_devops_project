from django.test import TestCase
from .models import Employee


class EmployeeModelTest(TestCase):

    def test_employee_creation(self):

        employee = Employee.objects.create(
            name="Rahul",
            email="rahul@gmail.com",
            department="IT",
            salary=25000
        )

        self.assertEqual(employee.name, "Rahul")
        self.assertEqual(str(employee), "Rahul")
        self.assertEqual(Employee.objects.count(), 1)
