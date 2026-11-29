# Spec: <Nome da feature>

| Campo | Valor |
|---|---|
| Status | 📝 Rascunho · 👀 Em revisão · ✅ Aprovada · 🚧 Em implementação · 🏁 Concluída |
| Autor | <nome> |
| Data | <AAAA-MM-DD> |
| Tamanho | P · M · G |
| Ticket | <link> |

---

## 1. Contexto
**Problema:** <qual dor ou necessidade existe hoje?>
**Por que agora:** <motivação, impacto, prazo>

## 2. Objetivo
<Uma frase: o que estará verdadeiro quando isto estiver pronto.>

**Métricas de sucesso (se houver):** <ex.: tempo de resposta < 200 ms>

## 3. Escopo
### Dentro
- <item>
### Fora (explicitamente)
- <item que não será feito agora>

## 4. Requisitos
### Funcionais
| ID | Requisito | Prioridade |
|---|---|---|
| RF1 | <O sistema deve...> | Must |
| RF2 | | Should |

### Não funcionais
| ID | Requisito |
|---|---|
| RNF1 | <desempenho, segurança, acessibilidade, compatibilidade> |

## 5. Critérios de aceite
- [ ] **CA1 (RF1):** **Dado** <estado inicial>, **quando** <ação>, **então** <resultado esperado>.
- [ ] **CA2 (RF2):** Dado..., quando..., então...
- [ ] **CA-erro:** Dado <entrada inválida>, quando..., então <erro tratado>.

## 6. Design técnico
### Abordagem
<Explicação da solução escolhida. Se houver alternativa descartada, diga em 1 linha por que foi descartada.>

### Arquivos afetados
| Arquivo | Mudança |
|---|---|
| `src/...` | criar / alterar / remover – <o quê> |

### Interfaces / contratos
```
<assinaturas, endpoints, schemas, eventos>
```

### Dados
<migrações, novos campos, impacto em dados existentes>

## 7. Plano de implementação
| # | Passo | Arquivos | Depende de | Paralelizável | Status |
|---|---|---|---|---|---|
| 1 | | | – | ✅ | ⬜ |
| 2 | | | 1 | ❌ | ⬜ |

## 8. Plano de testes
| Tipo | O que cobre | CA |
|---|---|---|
| Unitário | | CA1 |
| Integração | | CA2 |
| Manual / E2E | | |

**Comando de verificação:** `<npm test && npm run lint && npm run build>`

## 9. Riscos e mitigação
| Risco | Probabilidade | Impacto | Mitigação |
|---|---|---|---|

## 10. Rollout e rollback
- **Deploy:** <feature flag, ordem de migração>
- **Rollback:** <como desfazer>

## 11. Perguntas em aberto
- [ ] <pergunta> – responsável: <quem>

## 12. Histórico de decisões
| Data | Decisão | Motivo |
|---|---|---|
