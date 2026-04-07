package org.example.session2.controller;

import jakarta.servlet.ServletContext;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.math.BigDecimal;
import java.util.Calendar;
import java.util.Date;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;
import org.example.session2.model.Order;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class OrderController {

    private static final String TOTAL_VIEW_COUNTER = "totalViewCounter";
    private static final String TOTAL_VIEW_COUNT = "totalViewCount";

    @GetMapping("/orders")
    public String showOrders(
            HttpSession session,
            ServletContext application,
            HttpServletResponse response,
            Model model
    ) {
        if (session.getAttribute("loggedUser") == null) {
            return "redirect:/login";
        }

        List<Order> orders = List.of(
                new Order("DH001", "Laptop Dell Inspiron", new BigDecimal("18500000"), buildDate(2026, Calendar.APRIL, 1)),
                new Order("DH002", "Chu\u1ed9t Logitech MX Master", new BigDecimal("2490000"), buildDate(2026, Calendar.APRIL, 2)),
                new Order("DH003", "B\u00e0n ph\u00edm c\u01a1 Keychron", new BigDecimal("2890000"), buildDate(2026, Calendar.APRIL, 4)),
                new Order("DH004", "M\u00e0n h\u00ecnh LG 27 inch", new BigDecimal("5690000"), buildDate(2026, Calendar.APRIL, 5))
        );

        model.addAttribute("orderList", orders);
        setNoCache(response);
        updateApplicationViewCount(application);
        return "orders";
    }

    private void updateApplicationViewCount(ServletContext application) {
        AtomicInteger counter = (AtomicInteger) application.getAttribute(TOTAL_VIEW_COUNTER);
        if (counter == null) {
            synchronized (application) {
                counter = (AtomicInteger) application.getAttribute(TOTAL_VIEW_COUNTER);
                if (counter == null) {
                    counter = new AtomicInteger(0);
                    application.setAttribute(TOTAL_VIEW_COUNTER, counter);
                }
            }
        }
        application.setAttribute(TOTAL_VIEW_COUNT, counter.incrementAndGet());
    }

    private void setNoCache(HttpServletResponse response) {
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);
    }

    private Date buildDate(int year, int month, int dayOfMonth) {
        Calendar calendar = Calendar.getInstance();
        calendar.set(year, month, dayOfMonth, 0, 0, 0);
        calendar.set(Calendar.MILLISECOND, 0);
        return calendar.getTime();
    }
}
