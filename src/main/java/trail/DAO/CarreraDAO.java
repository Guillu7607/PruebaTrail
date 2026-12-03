package trail.DAO;

import org.hibernate.Session;
import org.hibernate.Transaction;
import trail.modelo.Carrera;
import trail.modelo.Organizador;
import trail.util.HibernateUtil;
import trail.util.MySQLConnection;

import java.sql.*;

public class CarreraDAO implements ICarrerDAO{
    @Override
    public void eliminar(Carrera carrera) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            Carrera managed = session.get(Carrera.class, carrera.getId());
            if (managed != null) {
                if (managed.getOrganizador() != null) {
                    managed.getOrganizador().getCarreras().remove(managed);
                }
                session.remove(managed);
            }
            tx.commit();
        } catch (RuntimeException e) {
            if (tx != null && tx.isActive()) {
                tx.rollback();
            }
            throw e;
        }
    }



    @Override
    public void listar() {


    }

    @Override
    public void insert(Carrera carrera) {
        String sql = "INSERT INTO Carrera (idcarrera, nombre, distancia_km,fecha, organizador ) VALUES (?, ?, ?, ?, ?)";

        try (Connection conn = MySQLConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setInt(1, carrera.getId());
            ps.setString(2, carrera.getNombre());
            ps.setInt(3, carrera.getDistanciaKm());
            ps.setDate(4, Date.valueOf(carrera.getFecha()));
            ps.setInt(5, carrera.getOrganizador().getId());
            ps.executeUpdate();

            try (ResultSet keys = ps.getGeneratedKeys()) {
                if (keys.next()) {
                    carrera.setId(keys.getInt(1));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error al insertar la carrera", e);
        }
    }
}
