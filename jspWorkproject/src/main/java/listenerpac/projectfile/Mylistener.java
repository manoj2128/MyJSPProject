package listenerpac.projectfile;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

import javax.naming.InitialContext;
import javax.naming.NamingException;
import javax.sql.DataSource;

import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import pro.Data.*;
import pro.Reload.*;

/**
 * Application Lifecycle Listener implementation class MyListener
 *
 */
@WebListener
public class Mylistener implements ServletContextListener {

    private ScheduledExecutorService scheduler;

    public void contextInitialized(ServletContextEvent sce) {

        try {

            InitialContext ic = new InitialContext();

            DataSource ds = (DataSource) ic.lookup("java:/comp/env/ProjectTable/TestDB");

            Data d = new Data(ds);

            d.reload();

            sce.getServletContext().setAttribute("data", d);

            scheduler = Executors.newSingleThreadScheduledExecutor();

            scheduler.scheduleAtFixedRate(new Reloader(d), 0, 1, TimeUnit.SECONDS);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void contextDestroyed(ServletContextEvent sce) {

        if (scheduler != null) {
            scheduler.shutdownNow();
        }

    }
}
