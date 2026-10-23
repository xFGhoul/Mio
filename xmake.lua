set_project("Mio")
set_version("0.1.0")

add_rules("mode.debug", "mode.release")

add_requires("imgui", { configs = {dx12 = true, win32 = true}})
add_requires("imgui-file-dialog 0.6.8")

target("Mio")
    set_kind("binary")
    add_files("src/*.cpp")
    add_packages("imgui")
    add_syslinks("d3d12", "dxgi")
    set_languages("c++23")
