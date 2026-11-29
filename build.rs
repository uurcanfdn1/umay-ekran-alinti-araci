fn main() {
    println!("cargo:rerun-if-changed=assets/winss.rc");
    println!("cargo:rerun-if-changed=assets/winss.ico");
    #[cfg(target_os = "windows")]
    let _ = embed_resource::compile("assets/winss.rc", embed_resource::NONE);
}
