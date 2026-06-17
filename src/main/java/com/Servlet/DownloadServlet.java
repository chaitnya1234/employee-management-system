
package com.Servlet;
import java.io.IOException;
import java.io.OutputStream;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import com.DAO.PostDAO;
import com.Db.DBConnect;
import com.User.Post;

public class DownloadServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
                try{
                    int id = Integer.parseInt(request.getParameter("id"));
                    // Get the file name from the request parameter
                    String fileName = request.getParameter("file");
                    PostDAO dao = new PostDAO(DBConnect.getConn());
                    Post p = dao.getDataById(id);
                    response.setContentType("application/pdf");
                    
                    OutputStream os = response.getOutputStream();
                    byte[] file = null;
                    switch(fileName) {
                        case "pan":
                            response.setHeader("Content-Disposition", "attachment;filename=pan_card.pdf");
                            file = p.getPan_card_file();
                            break;
                        case "aadhar":
                            response.setHeader("Content-Disposition", "attachment;filename=aadhar_card.pdf");
                            file = p.getAadhar_card_file();
                            break;
                        case "experience":
                            response.setHeader("Content-Disposition", "attachment;filename=experience_certificate.pdf");
                            file = p.getExperience_cert_file();
                            break;
                        case "10th":
                            response.setHeader("Content-Disposition", "attachment;filename=10th_certificate.pdf");
                            file = p.getCertificate_10_file();
                            break;
                        case "12th":
                            response.setHeader("Content-Disposition", "attachment;filename=12th_certificate.pdf");
                            file = p.getCertificate_12_file();
                            break;
                        default:
                            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid file name");
                            return;
                    }
                            
                    if (file != null) {
                        System.out.println("file Size: " + file.length);       
                        os.write(file);
                    } else {
                        response.sendError(HttpServletResponse.SC_NOT_FOUND, "File not found");
                        return;
                    }
                    os.flush();
                    os.close();
                }
                catch(Exception e){
                    e.printStackTrace();
                }
    }
}