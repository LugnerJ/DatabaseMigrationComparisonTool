package IDP_Jonas.execution;

import lombok.Getter;

@Getter
public class MigrationExecutionException extends RuntimeException {

    private final MigrationResult result;

    public MigrationExecutionException(MigrationResult result) {
        super(result.errorDescription(), result.error());
        this.result = result;
    }
}
