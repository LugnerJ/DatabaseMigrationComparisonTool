package IDP_Jonas.state;

import org.junit.jupiter.api.Test;

import static org.assertj.core.api.Assertions.assertThat;

class ExpressionNormalizerTest {

    private static void same(String postgres, String cedar) {
        assertThat(ExpressionNormalizer.normalize(cedar)).isEqualTo(ExpressionNormalizer.normalize(postgres));
    }

    @Test
    void defaultsAsBothDatabasesPrintThem() {
        // pg_get_expr output of PostgreSQL 16 and CedarDB for the same columns
        same("'abc'::character varying", "'abc'::varchar");
        same("now()", "pg_catalog.now()");
        same("nextval('t_id_seq'::regclass)", "nextval('public.t_id_seq')");
        same("true", "true");
        same("CURRENT_TIMESTAMP", "now()");
    }

    @Test
    void checksAsBothDatabasesPrintThem() {
        same("CHECK (((amount > (0)::numeric) AND (amount < (1000)::numeric)))", "CHECK (amount > 0 AND amount < 1000)");
        same("CHECK (((status)::text = ANY ((ARRAY['a'::character varying, 'b'::character varying])::text[])))",
                "CHECK (status IN ('a', 'b'))");
        same("CHECK (((email)::text ~~ '%@%'::text))", "CHECK (email LIKE '%@%')");
        same("CHECK (((rating >= 1) AND (rating <= 5)))", "CHECK (rating BETWEEN 1 AND 5)");
        same("CHECK ((created_at < (now() + '1 day'::interval)))", "CHECK (created_at < pg_catalog.now() + '1 day')");
        same("CHECK ((length(TRIM(BOTH FROM event_action)) > 0))", "CHECK (length(trim(event_action)) > 0)");
    }

    @Test
    void realDifferencesRemain() {
        assertThat(ExpressionNormalizer.normalize("CHECK ((amount > (0)::numeric))"))
                .isNotEqualTo(ExpressionNormalizer.normalize("CHECK (amount >= 0)"));
        assertThat(ExpressionNormalizer.normalize("'abc'::character varying"))
                .isNotEqualTo(ExpressionNormalizer.normalize("'abd'::varchar"));
        assertThat(ExpressionNormalizer.normalize("CHECK ((a > b))"))
                .isNotEqualTo(ExpressionNormalizer.normalize("CHECK (b > a)"));
    }

    @Test
    void castToAWordTypeDoesNotSwallowTheRest() {
        assertThat(ExpressionNormalizer.normalize("(amount)::numeric AND (b > 1)")).isEqualTo("amount and b > 1");
        assertThat(ExpressionNormalizer.normalize(null)).isNull();
    }
}
