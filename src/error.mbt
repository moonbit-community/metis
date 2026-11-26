///|
#derive(Eq, Hash)
pub(all) suberror MetisError {
  Input
  Memory
  Error
  InvalidGraph
  InvalidMesh
  InvalidOptions
  UnsupportedIndexWidth
}

///|
fn raise_status(status : Int32) -> Unit raise MetisError {
  match status {
    1 => ()
    -2 => raise Input
    -3 => raise Memory
    -4 => raise Error
    _ => raise Error
  }
}

///|
pub extend MetisError with Eq::{not_equal, equal}

///|
pub extend MetisError with Hash::{hash, hash_combine}
