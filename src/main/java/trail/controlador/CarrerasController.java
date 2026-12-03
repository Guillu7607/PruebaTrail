package trail.controlador;

import javafx.fxml.FXML;
import javafx.scene.control.*;
import trail.DAO.CarreraDAO;
import trail.modelo.Carrera;
import trail.modelo.Organizador;
import trail.util.Navegador;

import java.time.LocalDate;

public class CarrerasController {
    Carrera carrera= new Carrera();

    @FXML private TextField txtNombre;
    @FXML private TextField txtDistancia;
    @FXML private DatePicker dpFecha;
    @FXML private ComboBox<Organizador> cbOrganizador;

    @FXML private TableView<Carrera> tblCarreras;
    @FXML private TableColumn<Carrera, Integer> colId;
    @FXML private TableColumn<Carrera, String> colNombre;
    @FXML private TableColumn<Carrera, Integer> colDistancia;
    @FXML private TableColumn<Carrera, LocalDate> colFecha;
    @FXML private TableColumn<Carrera, String> colOrganizador;

    @FXML
    private void initialize() {
        // TODO: configurar las columnas, cargar la tabla y el ComboBox
        // TODO: mostrar en los campos la carrera seleccionada
    }

    @FXML
    private void insertar() {
        // TODO
    }

    @FXML
    private void eliminar() {
        CarreraDAO carreraDAO = new CarreraDAO();
        carreraDAO.eliminar(carrera);
    }

    @FXML
    private void limpiar() {
        tblCarreras.getItems().clear();
        txtDistancia.clear();
        cbOrganizador.getItems().clear();
        txtNombre.clear();
        dpFecha.getEditor().clear();
    }

    // ---------- Navegación (ya implementada) ----------

    @FXML
    private void abrirInscripciones() {
        Carrera carrera = carreraSeleccionada();
        if (carrera == null) return;

        InscripcionesController destino =
                Navegador.irA("inscripciones.fxml", "Inscripciones de la carrera");
        destino.setCarrera(carrera);
    }

    @FXML
    private void abrirPatrocinios() {
        Carrera carrera = carreraSeleccionada();
        if (carrera == null) return;

        PatrociniosController destino =
                Navegador.irA("patrocinios.fxml", "Patrocinios de la carrera");
        destino.setCarrera(carrera);
    }

    private Carrera carreraSeleccionada() {
        Carrera carrera = tblCarreras.getSelectionModel().getSelectedItem();
        if (carrera == null) {
            Navegador.aviso("Selecciona una carrera en la tabla.");
        }
        return carrera;
    }
}
