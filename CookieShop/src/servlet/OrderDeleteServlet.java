package servlet;

import service.OrderService;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/order/delete")
public class OrderDeleteServlet extends HttpServlet {
    private OrderService orderService = new OrderService();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");

        response.setContentType("application/json;charset=utf-8");
        PrintWriter out = response.getWriter();

        if(id == null || id.isEmpty()) {
            out.print("{\"status\":0,\"message\":\"订单ID不能为空\"}");
            return;
        }

        try {
            orderService.delete(Integer.parseInt(id));
            out.print("{\"status\":1,\"message\":\"删除成功\"}");
        } catch(Exception e) {
            out.print("{\"status\":0,\"message\":\"删除失败: " + e.getMessage() + "\"}");
        }
    }
}