use thiserror::Error;

use crate::ast::Type;

#[derive(Error, Debug)]
pub enum InferenceError {
    #[error("Variable '{name}' not found in environment")]
    UnboundVariable { name: String },

    #[error("Cannot unify types: expected {expected}, found {actual}")]
    UnificationFailure { expected: Type, actual: Type },

    #[error("Occurs check failed: variable '{var}' occurs in type {ty}")]
    OccursCheck { var: String, ty: Type },

    #[error("Cannot unify tuples of different lengths: {left_len} vs {right_len}")]
    TupleLengthMismatch { left_len: usize, right_len: usize },

    #[error("Unknown constructor '{name}'")]
    UnknownConstructor { name: String },

    #[error("Unknown data type '{name}'")]
    UnknownDataType { name: String },

    #[error("Pattern type mismatch: expected {expected}, found {actual}")]
    PatternTypeMismatch { expected: Type, actual: Type },

    #[error("Constructor '{name}' expects {expected} arguments, but got {actual}")]
    ConstructorArityMismatch {
        name: String,
        expected: usize,
        actual: usize,
    },

    #[error("Match arms have incompatible types")]
    MatchArmTypeMismatch,

    #[error("Type application arity mismatch: {message}")]
    TypeApplicationMismatch { message: String },
}

pub type Result<T> = std::result::Result<T, InferenceError>;
