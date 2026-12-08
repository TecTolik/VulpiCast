# Rust conventions

How code in this workspace is written and when a change is done. Back to [`AGENTS.md`](../../AGENTS.md).

## General

- Keep functions small and focused
- Prefer returning `Result<T>` over panicking

### Error Handling
```rust
// Use the crate's error types, not anyhow in library code
use crate::error::{Error, Result};

// Propagate with ?
pub fn do_thing() -> Result<Thing> {
    let data = parse_data()?;
    Ok(Thing::new(data))
}
```

### Testing Pattern
```rust
#[cfg(test)]
mod tests {
    use super::*;

    mod function_name {
        use super::*;

        #[test]
        fn describes_behavior() {
            // Arrange
            let input = ...;
            
            // Act
            let result = function_name(input);
            
            // Assert
            assert_eq!(result, expected);
        }
    }
}
```

## Definition of Done (per function)

2. ✅ All tests in the module pass
3. ✅ No clippy warnings
4. ✅ Code formatted with rustfmt
5. ✅ Public items have doc comments
6. ✅ Crypto code uses zeroize for secrets
