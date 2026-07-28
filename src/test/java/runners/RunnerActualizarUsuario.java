package runners;

import com.intuit.karate.junit5.Karate;

public class RunnerActualizarUsuario {

    @Karate.Test
    Karate testAll() {
        return Karate.run("classpath:features/usuarios")
                .tags("@HappyPath","@ObtenerUsuarioNoExiste");
    }


}