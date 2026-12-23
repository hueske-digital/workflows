//! What rust.yml checks in test.yml.

#[test]
fn runs_with_the_named_toolchain() {
    assert_eq!(env!("RUSTUP_TOOLCHAIN").split('-').next(), Some("1.100.1"));
}
