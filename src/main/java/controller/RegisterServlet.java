package controller;

import dao.UserDAO;
import dao.RegistrationDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        UserDAO dao = new UserDAO();

        if (dao.usernameExists(username)) {
            request.setAttribute("error", "Username đã tồn tại!");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        boolean success = dao.register(username, password);

        if (success) {
            HttpSession session = request.getSession();
            session.setAttribute("username", username);

            request.setAttribute("registrations", new RegistrationDAO().getAll());
            request.getRequestDispatcher("registration-list.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Đăng ký thất bại!");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}