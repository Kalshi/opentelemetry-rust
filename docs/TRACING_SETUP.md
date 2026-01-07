# Minimal tracing setup

These notes show a minimal setup for Rust tracing + OpenTelemetry.

## Example

```rust
use tracing_subscriber::prelude::*;

fn init() {
    let subscriber = tracing_subscriber::registry()
        .with(tracing_subscriber::fmt::layer());
    tracing::subscriber::set_global_default(subscriber).ok();
}
