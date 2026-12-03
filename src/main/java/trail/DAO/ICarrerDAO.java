package trail.DAO;

import trail.modelo.Carrera;

public interface ICarrerDAO {
    public void eliminar(Carrera carrera);
    public void listar();
    void insert(Carrera carrera);
}
