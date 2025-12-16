extern crate winres;

use winres::WindowsResource;

static MANIFEST: &str = include_str!("../assets/manifest.xml");

fn main() {
    let mut res: WindowsResource = WindowsResource::new();

    res.set_manifest(MANIFEST);
    res.compile().unwrap();
}