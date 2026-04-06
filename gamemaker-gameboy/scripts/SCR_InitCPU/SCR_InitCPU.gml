function SCR_InitCPU() {
    var cpu = new Registers();

    // test BC
    cpu.set_bc(0x1234);
    show_debug_message(cpu.get_bc()); // 4660

    // test flags
    cpu.f.zero = true;
    cpu.f.carry = true;
    show_debug_message(cpu.f.to_byte()); // 0x90

    // test AF
    cpu.set_af(0xAB90);
    show_debug_message(cpu.a); // 0xAB
    show_debug_message(cpu.f.to_byte()); // 0x90

    global.cpu = cpu;
    global.cpu_started = true;
}