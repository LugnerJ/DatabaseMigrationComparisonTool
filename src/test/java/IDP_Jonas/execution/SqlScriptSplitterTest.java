package IDP_Jonas.execution;

import org.junit.jupiter.api.Test;

import static org.assertj.core.api.Assertions.assertThat;

class SqlScriptSplitterTest {

    @Test
    void splitsOnTopLevelSemicolons() {
        assertThat(SqlScriptSplitter.splitIntoStatements("CREATE TABLE a (id int);\n\nDROP TABLE a;"))
                .containsExactly("CREATE TABLE a (id int)", "DROP TABLE a");
    }

    @Test
    void keepsLastStatementWithoutSemicolon() {
        assertThat(SqlScriptSplitter.splitIntoStatements("SELECT 1; SELECT 2"))
                .containsExactly("SELECT 1", "SELECT 2");
    }

    @Test
    void ignoresSemicolonsInStringsAndIdentifiers() {
        assertThat(SqlScriptSplitter.splitIntoStatements("INSERT INTO t VALUES ('a;b', 'it''s;'); CREATE TABLE \"x;y\" (id int);"))
                .containsExactly("INSERT INTO t VALUES ('a;b', 'it''s;')", "CREATE TABLE \"x;y\" (id int)");
    }

    @Test
    void handlesBackslashEscapesInEscapeStrings() {
        assertThat(SqlScriptSplitter.splitIntoStatements("SELECT E'it\\';s'; SELECT 'a\\'; SELECT 2;"))
                .containsExactly("SELECT E'it\\';s'", "SELECT 'a\\'", "SELECT 2");
    }

    @Test
    void ignoresSemicolonsInDollarQuotedBodies() {
        String function = """
                CREATE FUNCTION f() RETURNS void AS $fn$
                BEGIN
                    RAISE NOTICE 'x;';
                    PERFORM $$nested;$$;
                END;
                $fn$ LANGUAGE plpgsql""";
        assertThat(SqlScriptSplitter.splitIntoStatements(function + ";\nSELECT f();"))
                .containsExactly(function, "SELECT f()");
    }

    @Test
    void doesNotTreatParametersOrIdentifiersAsDollarQuotes() {
        assertThat(SqlScriptSplitter.splitIntoStatements("PREPARE p AS SELECT $1; SELECT a$b$ FROM t; SELECT 3;"))
                .containsExactly("PREPARE p AS SELECT $1", "SELECT a$b$ FROM t", "SELECT 3");
    }

    @Test
    void ignoresSemicolonsInCommentsAndDropsCommentOnlyStatements() {
        assertThat(SqlScriptSplitter.splitIntoStatements("-- header; comment\nSELECT 1; /* a; /* nested; */ b; */ ; -- trailing;\n"))
                .containsExactly("-- header; comment\nSELECT 1");
    }
}
