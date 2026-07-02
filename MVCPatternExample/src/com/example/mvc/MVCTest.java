package com.example.mvc;

public class MVCTest {
    public static void main(String[] args) {
        System.out.println("--- Testing MVC Pattern ---");

        // 1. Instantiating student model (Simulated database load)
        Student model = retrieveStudentFromDb();

        // 2. Instantiating view (UI display element)
        StudentView view = new StudentView();

        // 3. Instantiating controller
        StudentController controller = new StudentController(model, view);

        // Render initial view details
        System.out.println("\n[Initial Display]");
        controller.updateView();

        // 4. Modify student name and grade through the controller
        System.out.println("\n[Action: Modifying Student info via Controller...]");
        controller.setStudentName("Robert Smith");
        controller.setStudentGrade("A+");

        // Render updated view details
        System.out.println("\n[Updated Display]");
        controller.updateView();
    }

    private static Student retrieveStudentFromDb() {
        Student student = new Student();
        student.setName("Robert");
        student.setId("STU-10025");
        student.setGrade("B+");
        return student;
    }
}
