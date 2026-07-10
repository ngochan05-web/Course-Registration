package controller;

import dao.RegistrationDAO;
import model.Registration;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;

@WebServlet("/registrations")
public class RegistrationServlet extends HttpServlet {

    private RegistrationDAO dao = new RegistrationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        if (action == null) {
            action = "list";
        }

        switch (action) {
            case "new":
                showNewForm(request, response);
                break;

            case "edit":
                showEditForm(request, response);
                break;

            case "delete":
                deleteRegistration(request, response);
                break;

            default:
                listRegistrations(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        if ("insert".equals(action)) {
            insertRegistration(request, response);
        } else if ("update".equals(action)) {
            updateRegistration(request, response);
        } else {
            listRegistrations(request, response);
        }
    }

    private void listRegistrations(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("registrations", dao.getAll());

        request.getRequestDispatcher("registration-list.jsp")
                .forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("registration-form.jsp")
                .forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        Registration registration = dao.getById(id);

        request.setAttribute("registration", registration);

        request.getRequestDispatcher("registration-form.jsp")
                .forward(request, response);
    }

    private void insertRegistration(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Registration registration = getRegistrationFromRequest(request);

        dao.add(registration);

        listRegistrations(request, response);
    }

    private void updateRegistration(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        Registration registration = getRegistrationFromRequest(request);
        registration.setId(id);

        dao.update(registration);

        listRegistrations(request, response);
    }

    private void deleteRegistration(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        dao.delete(id);

        listRegistrations(request, response);
    }

    private Registration getRegistrationFromRequest(HttpServletRequest request) {

        Registration registration = new Registration();

        registration.setStudentCode(request.getParameter("studentCode"));
        registration.setStudentName(request.getParameter("studentName"));
        registration.setEmail(request.getParameter("email"));
        registration.setMajor(request.getParameter("major"));
        registration.setCourseName(request.getParameter("courseName"));
        registration.setSemester(request.getParameter("semester"));
        registration.setSchoolYear(request.getParameter("schoolYear"));

        return registration;
    }
}