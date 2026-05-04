-- =========================================
-- Q1
-- =========================================
CREATE PROCEDURE student_grade_points
    @codigo_avaliacao VARCHAR(2)
AS
BEGIN
    SELECT 
        a.rotulo AS entidade_principal,
        a.grupo AS grupo_entidade,
        b.descricao AS item_descricao,
        b.categoria AS categoria_item,
        c.periodo_referencia AS referencia_temporal_01,
        c.ano_referencia AS referencia_temporal_02,
        c.valor_original AS valor_original,
        d.valor_convertido AS valor_convertido
    FROM entidade_principal a
    JOIN relacao_principal c 
        ON a.chave = c.chave_origem
    JOIN entidade_secundaria b 
        ON c.chave_destino = b.chave
    JOIN tabela_conversao d 
        ON c.valor_original = d.valor_original
    WHERE c.valor_original = @codigo_avaliacao;
END;
GO

-- =========================================
--Q2 
-- =========================================
CREATE FUNCTION return_instructor_location
(
    @rotulo_referencia VARCHAR(100)
)
RETURNS TABLE
AS
RETURN
(
    SELECT 
        e1.rotulo AS rotulo_principal,
        e2.descricao AS descricao_associada,
        r1.periodo_referencia AS referencia_periodo,
        r1.ano_referencia AS referencia_ano,
        r1.local_construcao AS referencia_local_01,
        r1.identificador_local AS referencia_local_02
    FROM entidade_principal e1
    JOIN relacao_secundaria r2 
        ON e1.chave = r2.chave_origem
    JOIN relacao_primaria r1 
        ON r2.chave_destino_01 = r1.chave_destino_01
        AND r2.chave_destino_02 = r1.chave_destino_02
        AND r2.periodo_referencia = r1.periodo_referencia
        AND r2.ano_referencia = r1.ano_referencia
    JOIN entidade_secundaria e2 
        ON r1.chave_destino_01 = e2.chave
    WHERE e1.rotulo = @rotulo_referencia
);
GO
