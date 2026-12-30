# Padrões de Projeto no Godot

> Exemplos práticos de **Padrões de Projeto (Design Patterns)** aplicados à **Godot Engine**, comparando implementações otimizadas com abordagens ingênuas (*naive*).

**Versão do Godot:** Godot 4.8 (`GL Compatibility`)

![Demonstração de Object Pooling](docs/media/object-pooling.png)

## Padrões inclusos

### Object Pooling ([`object-pooling/`](object-pooling/))
Demonstra o padrão **Object Pool** para reutilizar instâncias de projéteis em rajadas radiais (*bullet hell*), evitando picos de alocação e destruição de nós (`instantiate()` / `queue_free()`):

- **Com Object Pooling:**
  - Cena principal: [`object-pooling/object_pooling.tscn`](object-pooling/object_pooling.tscn)
  - Gerenciador de pool: [`PoolHandler`](object-pooling/scripts/pool_handler.gd) ([`pool_handler.tscn`](object-pooling/scenes/pool_handler.tscn))
  - Configuração via `Resource`: [`PoolConfig`](object-pooling/scripts/pool_config.gd) + [`bullet_pool_config.tres`](object-pooling/resources/bullet_pool_config.tres)
  - Jogador e projétil reutilizável: [`player.tscn`](object-pooling/scenes/player.tscn) ([`player.gd`](object-pooling/scripts/player.gd)), [`bullet.tscn`](object-pooling/scenes/bullet.tscn) ([`bullet.gd`](object-pooling/scripts/bullet.gd))
- **Sem Object Pooling (comparação *naive*):**
  - Cena comparativa: [`object-pooling/without-pooling/without_pooling.tscn`](object-pooling/without-pooling/without_pooling.tscn)
  - Scripts: [`naive_player.gd`](object-pooling/without-pooling/scripts/naive_player.gd) e [`naive_bullet.gd`](object-pooling/without-pooling/scripts/naive_bullet.gd)

## Controles

| Tecla | Ação |
|---|---|
| `W` `A` `S` `D` ou Setas | Mover o jogador |
| `Espaço` (segurar) | Disparar rajadas radiais de projéteis |

## Como executar

1. Clone o repositório:
   ```bash
   git clone https://github.com/GuaraProductions/padroes-de-projeto.git
   ```
2. Abra o **Godot 4.8**, clique em **Importar** e selecione o arquivo [`project.godot`](project.godot).
3. Abra [`object-pooling/object_pooling.tscn`](object-pooling/object_pooling.tscn) (ou [`without_pooling.tscn`](object-pooling/without-pooling/without_pooling.tscn) para comparar no Profiler/Monitor) e pressione `F6` para executar a cena.

## Licença

Consulte o arquivo [LICENSE](LICENSE) para mais detalhes.
