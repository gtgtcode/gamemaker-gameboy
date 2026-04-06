function Registers() constructor {
    a = 0;
    b = 0;
    c = 0;
    d = 0;
    e = 0;
    f = new Flags();
    h = 0;
    l = 0;

    self.get_bc = function() {
        return (b << 8) | c;
    }

    self.set_bc = function(value) {
        b = (value >> 8) & 0xFF;
        c = value & 0xFF;
    }

    self.get_de = function() {
        return (d << 8) | e;
    }

    self.set_de = function(value) {
        d = (value >> 8) & 0xFF;
        e = value & 0xFF;
    }

    self.get_hl = function() {
        return (h << 8) | l;
    }

    self.set_hl = function(value) {
        h = (value >> 8) & 0xFF;
        l = value & 0xFF;
    }

    self.get_af = function() {
        return (a << 8) | f.to_byte();
    }

    self.set_af = function(value) {
        a = (value >> 8) & 0xFF;
        f.from_byte(value & 0xF0);
    }
}