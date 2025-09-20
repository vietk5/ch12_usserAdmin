// Source code is decompiled from a .class file using FernFlower decompiler (from Intellij IDEA).
package murach.sql;

import java.sql.Connection;
import java.sql.SQLException;
import javax.naming.InitialContext;
import javax.naming.NamingException;
import javax.sql.DataSource;

public class ConnectionPool {
   private static ConnectionPool pool = null;
   private static DataSource dataSource = null;

   private ConnectionPool() {
      try {
         InitialContext ic = new InitialContext();
         dataSource = (DataSource)ic.lookup("java:/comp/env/jdbc/murach_email");
      } catch (NamingException var2) {
         System.out.println(var2);
      }

   }

   public static synchronized ConnectionPool getInstance() {
      if (pool == null) {
         pool = new ConnectionPool();
      }

      return pool;
   }

   public Connection getConnection() {
      try {
         return dataSource.getConnection();
      } catch (SQLException var2) {
         System.out.println(var2);
         return null;
      }
   }

   public void freeConnection(Connection c) {
      try {
         c.close();
      } catch (SQLException var3) {
         System.out.println(var3);
      }

   }
}
