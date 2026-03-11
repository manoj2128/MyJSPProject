package pro.Data;

import java.sql.*;
import java.util.*;
import javax.sql.DataSource;

public class Data {

    private DataSource ds;
    private List<Map<String, Object>> list = new ArrayList<>();

    public Data(DataSource ds) {
        this.ds = ds;
    }
    

    public synchronized void reload() {

        List<Map<String, Object>> newList = new ArrayList<>();

        try (Connection con = ds.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery("select * from EmployeesDetails")) {

            ResultSetMetaData md = rs.getMetaData();
            int columns = md.getColumnCount();

            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                for (int i = 1; i <= columns; i++) {
                    row.put(md.getColumnName(i), rs.getObject(i));
                }
                newList.add(row);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        list = newList;
    }

    public synchronized List<Map<String, Object>> getData() {
        return list;
    }
}