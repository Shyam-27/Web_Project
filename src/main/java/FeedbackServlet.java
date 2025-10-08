import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.xml.parsers.*;
import org.w3c.dom.*;
import javax.xml.transform.*;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;

public class FeedbackServlet extends HttpServlet {
    private String xmlFilePath;

    @Override
    public void init() {
        xmlFilePath = getServletContext().getRealPath("/") + "feedback.xml";
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String username = request.getParameter("username");
            String email = request.getParameter("email");
            String message = request.getParameter("message");
            String rating = request.getParameter("rating");

            File xmlFile = new File(xmlFilePath);
            DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
            DocumentBuilder builder = factory.newDocumentBuilder();
            Document doc;

            if (xmlFile.exists()) {
                doc = builder.parse(xmlFile);
            } else {
                doc = builder.newDocument();
                Element root = doc.createElement("feedbacks");
                doc.appendChild(root);
            }

            Element root = doc.getDocumentElement();

            Element feedback = doc.createElement("feedback");

            Element uname = doc.createElement("username");
            uname.appendChild(doc.createTextNode(username));
            feedback.appendChild(uname);

            Element mail = doc.createElement("email");
            mail.appendChild(doc.createTextNode(email));
            feedback.appendChild(mail);

            Element msg = doc.createElement("message");
            msg.appendChild(doc.createTextNode(message));
            feedback.appendChild(msg);

            Element rate = doc.createElement("rating");
            rate.appendChild(doc.createTextNode(rating));
            feedback.appendChild(rate);

            root.appendChild(feedback);

            // Save back to file
            TransformerFactory transformerFactory = TransformerFactory.newInstance();
            Transformer transformer = transformerFactory.newTransformer();
            transformer.setOutputProperty(OutputKeys.INDENT, "yes");
            DOMSource source = new DOMSource(doc);
            StreamResult result = new StreamResult(xmlFile);
            transformer.transform(source, result);

            response.setContentType("text/html");
            response.getWriter().println("<h3>Feedback submitted successfully!</h3>");
            response.getWriter().println("<a href='feedback.xml'>View All Feedback</a>");

        } catch (Exception e) {
            throw new ServletException("Error saving feedback", e);
        }
    }
}
